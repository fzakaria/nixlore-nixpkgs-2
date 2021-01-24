From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/nomad: enforce specific data_dir semantics
Date: Sun, 24 Jan 2021 00:42:45 +0000
Message-ID: <109768.rc563218488@nixpkgs.nixlore.dev>
In-Reply-To: <109768.rc559855560@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev> <109768.rc559855560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768#discussion_r563218488
X-GitHub-Login: cpcloud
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

Thanks, that clears it up. I'll drop `User` altogether.
