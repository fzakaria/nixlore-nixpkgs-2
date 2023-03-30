From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 10:01:21 +0000
Message-ID: <223749.rc1153028526@nixpkgs.nixlore.dev>
In-Reply-To: <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1153028526
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    services.wgautomesh.settings = {
> +      gossip_secret_file = mkIf cfg.enableGossipEncryption gossipSecretFile;
> +      persist_file = mkIf cfg.enablePersistence "/var/lib/wgautomesh/state";
> +    };
> +
> +    environment.etc."wgautomesh.toml".source =

There is no need to put it in `/etc/`.


You can put `configFile = settingsFormat.generate "wgautomesh-config.toml" ...;` in the top `let ... in` and use `"${getExe pkgs.wgautomesh} ${configFile}"` for `ExecStart`.
