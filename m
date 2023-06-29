From: "yvan-sraka" <yvan-sraka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Thu, 29 Jun 2023 08:49:38 +0000
Message-ID: <220486.rc1246328616@nixpkgs.nixlore.dev>
In-Reply-To: <220486.rc1244838267@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.rc1244838267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1246328616
X-GitHub-Login: yvan-sraka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blst/default.nix b/pkgs/development/libraries/blst/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation ( finalAttrs: {
> +  name = "blst-0.3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "supranational";
> +    repo = "blst";
> +    rev = "03b5124029979755c752eec45f3c29674b558446";
> +    hash = "01m28xxmm1x7riwyax7v9rycwl5isi06h2b2hl4gxnnylkayisn5";

Here is the set of commands I used to test that this PR still works:
```
yvan@X230 ~ % gh repo clone iquerejeta/nixpkgs
yvan@X230 ~ % export NIX_PATH=nixpkgs=$(pwd)/nixpkgs
yvan@X230 ~ % nix repl                   
Welcome to Nix 2.13.3. Type :? for help.

nix-repl> pkgs = import <nixpkgs> {}
nix-repl> pkgs.libblst               
error: hash '01m28xxmm1x7riwyax7v9rycwl5isi06h2b2hl4gxnnylkayisn5' does not include a type, nor is the type otherwise known from context
```
You should have written ` hash = "sha256:01m28xxmm1x7riwyax7v9rycwl5isi06h2b2hl4gxnnylkayisn5";` (with `sha256` prefix) 😉
