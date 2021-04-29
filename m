From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opusfile: fix windows compilation
Date: Thu, 29 Apr 2021 23:50:35 +0000
Message-ID: <120912.rc623497529@nixpkgs.nixlore.dev>
In-Reply-To: <120912.patch.e1b933ccdc67@nixpkgs.nixlore.dev>
References: <120912@nixpkgs.nixlore.dev> <120912.patch.e1b933ccdc67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120912#discussion_r623497529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/opusfile/default.nix b/pkgs/applications/audio/opusfile/default.nix
> @@ -1,23 +1,27 @@
> [...]
>    configureFlags = [ "--disable-examples" ];
>  
>    meta = with lib; {
>      description = "High-level API for decoding and seeking in .opus files";
>      homepage = "https://www.opus-codec.org/";
>      license = licenses.bsd3;
> -    platforms = platforms.linux ++ platforms.darwin;
> +    platforms = with platforms; linux ++ darwin ++ windows;

```suggestion
    platforms = platforms.all;
```
