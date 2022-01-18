From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Tue, 18 Jan 2022 17:43:43 +0000
Message-ID: <140147.rc787005791@nixpkgs.nixlore.dev>
In-Reply-To: <140147.rc720487576@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev> <140147.rc720487576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#discussion_r787005791
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -72,66 +49,49 @@ let
> [...]
> -    '';
> -
>      configureFlags = [
> -      "CONFIG+=no-client"
> -    ] ++ lib.optional (!iceSupport) "CONFIG+=no-ice"
> -      ++ lib.optional grpcSupport "CONFIG+=grpc";
> +      "-D client=OFF"
> +      "-D ice=OFF" # temporary off

CMake uses pkg-config and it can not find the zeroc-ice library. AFAICS the zeroc-ice package doesn't come with a pkg-config file. Needs more investigation.
