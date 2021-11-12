From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: Add support for darwin platforms
Date: Fri, 12 Nov 2021 10:03:43 +0000
Message-ID: <145552.rc748123960@nixpkgs.nixlore.dev>
In-Reply-To: <145552.patch.0996886c85dd@nixpkgs.nixlore.dev>
References: <145552@nixpkgs.nixlore.dev> <145552.patch.0996886c85dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145552#discussion_r748123960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
> @@ -94,11 +105,11 @@ stdenv.mkDerivation rec {
> [...]
>      description = "unix-like reverse engineering framework and commandline tools";
>      homepage = "http://radare.org/";
> -    license = lib.licenses.gpl2Plus;
> -    maintainers = with lib.maintainers; [ raskin makefu mic92 ];
> -    platforms = with lib.platforms; linux;
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ raskin makefu mic92 arkivm ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
