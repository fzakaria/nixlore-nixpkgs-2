From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/flakeAutoUpgrade: init
Date: Wed, 11 Dec 2024 08:02:24 +0000
Message-ID: <229085.rc1879555604@nixpkgs.nixlore.dev>
In-Reply-To: <229085.patch.fbb32d1e3e94@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev> <229085.patch.fbb32d1e3e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085#discussion_r1879555604
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
> @@ -0,0 +1,295 @@
> [...]
> +        (mkIf (cfg.credentials != null) {
> +          LoadCredential = "passwordFile:${cfg.credentials.passwordFile}";
> +        })
> +        (mkIf (cfg.ssh != null) { LoadCredential = "sshKey:${cfg.ssh.key}"; })
> +      ];
> +      script = ''
> +        if [ ! -d repo ]; then
> +          ${pkgs.git}/bin/git clone ${cfg.remote} repo

```suggestion
          ${lib.getExe pkgs.git} clone "${cfg.remote}" repo
```
Same below
