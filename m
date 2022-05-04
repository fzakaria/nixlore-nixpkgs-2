From: "pacak" <pacak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate does not support features with spaces
Date: Wed, 04 May 2022 03:38:55 +0000
Message-ID: <90605.c1116897000@nixpkgs.nixlore.dev>
In-Reply-To: <90605@nixpkgs.nixlore.dev>
References: <90605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90605#issuecomment-1116897000
X-GitHub-Login: pacak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is a feature with a space in it a valid name to start with, according to cargo?

No. 

>> Feature names may include characters from the [Unicode XID standard](https://unicode.org/reports/tr31/) (which includes most letters), and additionally allows starting with _ or digits 0 through 9, and after the first character may also contain -, +, or ..

In practice it's even more restricted:

>> [crates.io](https://crates.io/) imposes additional constraints on feature name syntax that they must only be [ASCII alphanumeric](https://doc.rust-lang.org/std/primitive.char.html#method.is_ascii_alphanumeric) characters or _, -, or +.
