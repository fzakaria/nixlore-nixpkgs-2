From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: throw vs assert in packages
Date: Thu, 13 Jan 2022 21:06:02 +0000
Message-ID: <154292.c1012515441@nixpkgs.nixlore.dev>
In-Reply-To: <154292@nixpkgs.nixlore.dev>
References: <154292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154292#issuecomment-1012515441
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that nothing prevents us from having asserts *and* nice error messages:

```
assert foo || throw "my nice error message";
# …
```

I've been putting off converting `lib.assertMsg` to do something similar for a while now — I think that would already be an easy improvement.

The trick that makes `throwIfNot` work, return the identity function, is nice, but I fear it may be confusing to casual readers how this code (imperative looking, missing expected parentheses) even works. The assert syntax is clearer here and would be covered in an introduction to the expression language.
