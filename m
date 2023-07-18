From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boinc: add headless option
Date: Tue, 18 Jul 2023 13:08:22 +0000
Message-ID: <244146.rc1266750021@nixpkgs.nixlore.dev>
In-Reply-To: <244146.patch.3f99b556de2a@nixpkgs.nixlore.dev>
References: <244146@nixpkgs.nixlore.dev> <244146.patch.3f99b556de2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244146#discussion_r1266750021
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
> @@ -66,7 +68,11 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelBuilding = true;
>  
> -  configureFlags = [ "--disable-server" ];
> +  configureFlags = (if headless then [
> +    "--disable-server --disable-manager"
> +  ] else [
> +    "--disable-server"
> +  ]);

```suggestion
configureFlags = [ "--disable-server" ] ++ lib.optionals headless [ "--disable-manager" ];
```
