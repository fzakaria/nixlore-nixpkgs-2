From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/nomad: enforce specific data_dir semantics
Date: Tue, 19 Jan 2021 01:07:08 +0000
Message-ID: <109768.rc559855560@nixpkgs.nixlore.dev>
In-Reply-To: <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev> <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768#discussion_r559855560
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -108,24 +108,25 @@ in
> [...]
> +          LimitNPROC = "infinity";
> +          OOMScoreAdjust = -1000;
> +          Restart = "on-failure";
> +          RestartSec = 2;
> +          # Agrees with the default `data_dir = "/var/lib/nomad"` in `settings` above.
> +          StateDirectory = "nomad";
> +          TasksMax = "infinity";
> +          User = optionalString cfg.dropPrivileges "nomad";

You may want to just unconditionally set this for simplicity. I'm not sure what `User = "";` means to `systemd` 🤔
