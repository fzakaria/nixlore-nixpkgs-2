From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Thu, 01 Apr 2021 14:12:37 +0000
Message-ID: <118192.rc605690788@nixpkgs.nixlore.dev>
In-Reply-To: <118192.rc605635377@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev> <118192.rc605635377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#discussion_r605690788
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    users.extraUsers.moodle = {
> +      isNormalUser = false;
> +      home = cfg.directory;
> +      createHome = true;

Thank you for clearing this up! I'll follow your suggestion, using `StateDirectory = "moodle-dl"` to avoid conflics with the moodle module.

But does systemd guarantee that the StateDirectory will exist before ExecStartPre is run? (Which copies the configuration file to `cfg.directory`)
