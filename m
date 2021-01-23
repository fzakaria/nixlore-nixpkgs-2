From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/nomad: enforce specific data_dir semantics
Date: Sat, 23 Jan 2021 23:54:50 +0000
Message-ID: <109768.rc563214661@nixpkgs.nixlore.dev>
In-Reply-To: <109768.rc559855560@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev> <109768.rc559855560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768#discussion_r563214661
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

It looks like setting `User=` in a systemd unit is valid and will use the default of `root`. That does seem consistent with what's written here https://systemd.io/USER_NAMES/, and _sort of_ consistent with https://www.freedesktop.org/software/systemd/man/systemd.exec.html#User= considering the notion of relaxed rules which doesn't seem to preclude the empty string.

An empty string might also have some kind of systemd-wide meaning like "Use the default when an empty string is encountered", but I couldn't find anything to that effect anywhere.

In any case I don't think we should unconditionally set this to nomad, since nomad is perfectly fine to run as root. Unconditionally setting the user to nomad means users must have statically created the `nomad` user or use the dynamic users feature.
