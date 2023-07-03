From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: init at 1.9
Date: Mon, 03 Jul 2023 04:04:42 +0000
Message-ID: <240569.rc1250177866@nixpkgs.nixlore.dev>
In-Reply-To: <240569.rc1249055170@nixpkgs.nixlore.dev>
References: <240569@nixpkgs.nixlore.dev> <240569.rc1249055170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240569#discussion_r1250177866
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fpattern/default.nix b/pkgs/development/libraries/fpattern/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "1.9";
> +  pname = "fpattern";
> +  outputs = [ "out" "dev" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "Loadmaster";
> +    repo = finalAttrs.pname;

Agreed in principle but I must point out that half of the existing packages seem to make the same mistake. I'll avoid it in future but it doesn't seem meaningful to correct now, unless you feel very strongly.

Thanks for your attention to these PRs btw.

```
nixpkgs/pkgs on  master [!] 
$ \grep -R 'repo = "' .  | wc -l   
10806

nixpkgs/pkgs on  master [!] 
$ \grep -R 'repo = pname' .  | wc -l
4794
```
