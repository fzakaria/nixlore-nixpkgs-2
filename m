From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oddjob: init at 0.34.7
Date: Wed, 13 Jul 2022 17:14:26 +0000
Message-ID: <181366.rc920323029@nixpkgs.nixlore.dev>
In-Reply-To: <181366.rc920314357@nixpkgs.nixlore.dev>
References: <181366@nixpkgs.nixlore.dev> <181366.rc920314357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181366#discussion_r920323029
X-GitHub-Login: SohamG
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

Can you supress creation of the default .service file? Maybe nix is installing it when the package builds and then the option is installing it again with the mkIf
