From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Thu, 01 Apr 2021 13:22:57 +0000
Message-ID: <118192.rc605653752@nixpkgs.nixlore.dev>
In-Reply-To: <118192.rc605639078@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev> <118192.rc605639078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#discussion_r605653752
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
> @@ -0,0 +1,63 @@
> [...]
> +      enable = true;
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = config.users.extraUsers.moodle.name;
> +        WorkingDirectory = cfg.directory;
> +      };
> +      wants = [ "network-online.target" ];
> +      script = "${cfg.package}/bin/moodle-dl";

Is there a reason one should use the `serviceConfig` options instead of `script`? If so, do you know why `script` is there in the first place?
