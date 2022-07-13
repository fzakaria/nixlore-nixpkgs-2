From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oddjob: init at 0.34.7
Date: Wed, 13 Jul 2022 17:11:27 +0000
Message-ID: <181366.rc920320527@nixpkgs.nixlore.dev>
In-Reply-To: <181366.rc920314357@nixpkgs.nixlore.dev>
References: <181366@nixpkgs.nixlore.dev> <181366.rc920314357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181366#discussion_r920320527
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/oddjobd.nix b/nixos/modules/services/admin/oddjobd.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +    systemd.services.oddjobd = {
> +      wantedBy = ["multi-user.target"];
> +      after = ["network.target"];
> +      description = "DBUS Odd-job Daemon";
> +      enable = true;
> +      documentation = ["man:oddjobd(8)" "man:oddjobd.conf(5)"];
> +      #serviceConfig = {

No. But without it I think we try to create the service twice...
