From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zoom.us: darwin support
Date: Tue, 26 Apr 2022 15:22:55 +0000
Message-ID: <166428.rc858854883@nixpkgs.nixlore.dev>
In-Reply-To: <166428.patch.38aec67f6a93@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev> <166428.patch.38aec67f6a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428#discussion_r858854883
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -28,8 +30,27 @@
> [...]
>  let
> -  version = "5.9.6.2225";
> +  inherit (stdenv.hostPlatform) system;
> +  throwSystem = throw "Unsupported system: ${system}";
> +
> +  # Zoom versions are released at different times for each platform and linux
> +  # is stuck on 5.9.6 until https://github.com/NixOS/nixpkgs/pull/166085 is
> +  # merged

Nit:

```suggestion
  # resolved
```
