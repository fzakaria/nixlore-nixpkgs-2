From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-bridge: fix roon bridge service breakage
Date: Mon, 12 Dec 2022 16:13:07 +0000
Message-ID: <205677.rc1046035130@nixpkgs.nixlore.dev>
In-Reply-To: <205677.patch.9ccb6a3ac678@nixpkgs.nixlore.dev>
References: <205677@nixpkgs.nixlore.dev> <205677.patch.9ccb6a3ac678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205677#discussion_r1046035130
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-bridge/default.nix b/pkgs/servers/roon-bridge/default.nix
> @@ -56,10 +57,6 @@ stdenv.mkDerivation {
>        mkdir -p $out
>        mv * $out
>  
> -      rm $out/check.sh
> -      rm $out/start.sh
> -      rm $out/VERSION

These get removed for a reason, the issue though is the NixOS module references `start.sh` when it should just call the `RoonBridge` binary directly.

IOW, you need to fix this: https://github.com/NixOS/nixpkgs/blob/45b92369d6fafcf9e462789e98fbc735f23b5f64/nixos/modules/services/audio/roon-bridge.nix#L45

You can see how the `roon-server` module does the right thing here: https://github.com/NixOS/nixpkgs/blob/45b92369d6fafcf9e462789e98fbc735f23b5f64/nixos/modules/services/audio/roon-server.nix#L45
