From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Thu, 19 Jan 2023 14:15:13 +0000
Message-ID: <204198.rc1081322518@nixpkgs.nixlore.dev>
In-Reply-To: <204198@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1081322518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
>  
>    checkInputs = [ bison ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

```suggestion
  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
```
this would apply to all similar code places.
