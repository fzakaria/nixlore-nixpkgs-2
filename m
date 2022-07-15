From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runzip: enable for Darwin
Date: Fri, 15 Jul 2022 14:18:48 +0000
Message-ID: <181586.rc922212530@nixpkgs.nixlore.dev>
In-Reply-To: <181586.patch.ee0389d810f9@nixpkgs.nixlore.dev>
References: <181586@nixpkgs.nixlore.dev> <181586.patch.ee0389d810f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181586#discussion_r922212530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/runzip/default.nix b/pkgs/tools/archivers/runzip/default.nix
> @@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
> [...]
>    meta = {
>      description = "A tool to convert filename encoding inside a ZIP archive";
> -    license = lib.licenses.bsd2 ;
> -    maintainers = [lib.maintainers.raskin];
> -    platforms = lib.platforms.linux;
> +    license = lib.licenses.bsd2;
> +    maintainers = [ lib.maintainers.raskin ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.unix;
```
