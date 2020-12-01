From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 8.9 -> 9.2
Date: Tue, 01 Dec 2020 22:07:37 +0000
Message-ID: <105615.rc533753319@nixpkgs.nixlore.dev>
In-Reply-To: <105615.rc533746804@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev> <105615.rc533746804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615#discussion_r533753319
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-with-env.nix b/pkgs/applications/science/math/sage/sage-with-env.nix
> @@ -13,7 +13,7 @@
>  , pari
>  , gmp
>  , gfan
> -, python2
> +, python

"python" here is not pkgs.python, because default.nix does
```
  python = pkgs.python3.override {
    packageOverrides = self: super: {
      sagelib = self.callPackage ./sagelib.nix {
...
  }}}
  sage-with-env = callPackage ./sage-with-env.nix {
    inherit python pythonEnv;
```
I felt it would be more consistent to use this overriden Python 3 package everywhere instead of using pkgs.python3. Do you think it would be less confusing to rename default.nix's `python` variable to `python3` and pass that along instead?
