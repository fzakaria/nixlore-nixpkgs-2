From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Mon, 25 Sep 2023 22:22:15 +0000
Message-ID: <254813.rc1336440114@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1336440114
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,162 @@
> [...]
> +      in
> +      {
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network-online.target" ];
> +        path = [ cfg.package pkgs.envsubst pkgs.wireguard-tools ];
> +
> +        script = ''
> +          envsubst -i ${config} -o $RUNTIME_DIRECTORY/config.toml

This `envsubst` should probably go in `ExecStartPre` (or `preStart` if you need it to have a wrapper script):

```
serviceConfig.ExecStartPre = "${pkgs.envsubst}/bin/envsubst -i ${config} -o $RUNTIME_DIRECTORY/config.toml";
```
