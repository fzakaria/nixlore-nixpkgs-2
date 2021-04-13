From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple SBCL versions load wrong ASDF file
Date: Tue, 13 Apr 2021 18:55:06 +0000
Message-ID: <119343.c818977794@nixpkgs.nixlore.dev>
In-Reply-To: <119343@nixpkgs.nixlore.dev>
References: <119343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119343#issuecomment-818977794
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 13 Apr 2021 at 11:25, Taylor Snead ***@***.***> wrote:
> It looks like if I clear out `~/.cache/lorri` and do
> `nix-collect-garbage`, the store has no SBCL 2.0.8 in it. When I do
> `nix develop`, the store contains both SBCL 2.0.8 and 2.1.2. I suspect
> this comes from my dependency
> [`lisp-overlay`](https://github.com/Nix-Lisp/lisp-overlay) using an
> older version of SBCL. I wouldn't think that that overlay could infect
> `clwrapper` in my derivation, though, without infecting my SBCL
> version? The issue must have more to do with this than my global
> environment. Maybe I should make an issue there?

nix-shell has --pure switch to make sure nothing leaks in

maybe nix develop has something similar
