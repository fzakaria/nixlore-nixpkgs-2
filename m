From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Tue, 18 Jan 2022 18:12:29 +0000
Message-ID: <140147.rc787027722@nixpkgs.nixlore.dev>
In-Reply-To: <140147.rc720488463@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev> <140147.rc720488463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#discussion_r787027722
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -8,55 +8,32 @@
> [...]
> -      "CONFIG+=no-bundled-speex"
> -      "DEFINES+=PLUGIN_PATH=${placeholder "out"}/lib/mumble"
> -    ] ++ lib.optional (!speechdSupport) "CONFIG+=no-speechd"
> -      ++ lib.optional jackSupport "CONFIG+=no-oss CONFIG+=no-alsa CONFIG+=jackaudio"
> -      ++ (overrides.configureFlags or [ ]);
> +    cmakeFlags = [
> +      "-D g15=OFF"
> +#     "-DRELEASE_ID=$(python ../scripts/mumble-version.py)"

RELEASE_ID parameter was dropped.
