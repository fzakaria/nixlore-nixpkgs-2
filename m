From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: throw vs assert in packages
Date: Mon, 10 Jan 2022 15:42:59 +0000
Message-ID: <154292.c1009007886@nixpkgs.nixlore.dev>
In-Reply-To: <154292@nixpkgs.nixlore.dev>
References: <154292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154292#issuecomment-1009007886
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason I prefer `throw` over `assert` is the user experience, specifically error messages:

 - The message always includes a verbose source location. This will point to the reusable validation logic, rather than the function that was called with unexpected inputs. This is mostly a problem for checkable values that reside in a reusable data structure like a list or attrset.
 - The message can not be customized.

But the author also suffers:
 - It is not a first-class value. You'd have to write `(x: assert foo != bar; x)` if you wanted to pass it anywhere, which is probably a higher order function, so now you'd get ridiculous lambdas like `seqMapAttrs (k: v: x: assert k != v; x)`.

And some more reasons:
 - "assertions" generally refer to _internal_ assumptions about a program's _own_ implementation, rather than inputs from a caller, let alone user. NixOS/module system [may](https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-999639778) still move to "checks".
 - It is redundant as a language construct.
 - It encourages use of incomplete syntax in writing (docs etc)

One area where assertions are actually nice, is in simple checks, such as
`assert withJpegSupport -> libjpeg != null;`, because here the original expression is a useful description of the error. It does still produce a verbose source location, which does not point to the probable cause, which in this case is the caller of the package function.

My preferred direction for this issue, is to make `types` better suited for input validation: https://github.com/NixOS/nixpkgs/issues/154178
