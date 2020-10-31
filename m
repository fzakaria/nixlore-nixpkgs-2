From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/fossil-server: init
Date: Sat, 31 Oct 2020 14:58:00 +0000
Message-ID: <102221.rc515505205@nixpkgs.nixlore.dev>
In-Reply-To: <102221.patch.27982e56ca99@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev> <102221.patch.27982e56ca99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221#discussion_r515505205
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
> @@ -149,6 +149,16 @@ in
> [...]
> +        ProtectSystem = "strict";
> +        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE CAP_DAC_READ_SEARCH";
> +        RestrictNamespaces = "uts ipc pid user cgroup";
> +        ProtectKernelTunables = "yes";
> +        ProtectKernelModules = "yes";
> +        ProtectControlGroups = "yes";
> +        PrivateDevices = "yes";
> +        RestrictSUIDSGID = true;

Added some options stolen from the `nginx` and `mysql` NixOS modules

Is there something to change?
