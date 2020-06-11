From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add socket-based IPFS support
Date: Thu, 11 Jun 2020 22:02:41 +0000
Message-ID: <90157.rc439096601@nixpkgs.nixlore.dev>
In-Reply-To: <90157.patch.2c2f6c0b381a@nixpkgs.nixlore.dev>
References: <90157@nixpkgs.nixlore.dev> <90157.patch.2c2f6c0b381a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90157#discussion_r439096601
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -251,34 +198,61 @@ in {
> [...]
> 
> -    systemd.services.ipfs-offline = recursiveUpdate baseService {
> -      description = "IPFS Daemon (offline mode)";
> -      wantedBy = mkIf (cfg.defaultMode == "offline") [ "multi-user.target" ];
> -      after = [ "ipfs-init.service" ];
> -      conflicts = [ "ipfs.service" "ipfs-norouting.service"];
> +    # Note the upstream service assumes default host / port
> +    # we should override it when a custom is provided above.

https://www.freedesktop.org/software/systemd/man/systemd.socket.html Perhaps NixOS handles this better already, but `ListenStream=` in an overrides file will reset the list, so then we can enable just the addresses specified above (which can be a list instead of a single address).
