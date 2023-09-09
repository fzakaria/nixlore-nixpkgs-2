From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf3: add option to run multiple servers simultaneously
Date: Sat, 09 Sep 2023 18:03:56 +0000
Message-ID: <239181.rc1320620022@nixpkgs.nixlore.dev>
In-Reply-To: <239181.rc1320616953@nixpkgs.nixlore.dev>
References: <239181@nixpkgs.nixlore.dev> <239181.rc1320616953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239181#discussion_r1320620022
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iperf3.nix b/nixos/modules/services/networking/iperf3.nix
> @@ -5,10 +5,15 @@ let
> [...]
>      enable = mkEnableOption (lib.mdDoc "iperf3 network throughput testing server");
>      port = mkOption {
> -      type        = types.ints.u16;
> +      type        = types.port;
>        default     = 5201;
>        description = lib.mdDoc "Server port to listen on for iperf3 client requests.";
>      };
> +    multipleServerPorts = mkOption {

The idea behind this was to preserve backwards compatibility. Renaming `port` to `ports` and changing its type will break things.
