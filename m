From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:40:30 +0000
Message-ID: <108022.rc550419408@nixpkgs.nixlore.dev>
In-Reply-To: <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550419408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blobby/default.nix b/pkgs/games/blobby/default.nix
> @@ -26,13 +25,12 @@ stdenv.mkDerivation rec {
> [...]
> +  meta = with stdenv.lib; {
>      description = ''A blobby volleyball game'';
> -    license = stdenv.lib.licenses.bsd3;
> -    platforms = with stdenv.lib.platforms; linux;
> -    maintainers = with stdenv.lib.maintainers; [raskin];
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [raskin];

```suggestion
    maintainers = with maintainers; [ raskin ];
```
