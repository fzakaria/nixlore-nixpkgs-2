From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 10:29:18 +0000
Message-ID: <258558.rc1372942440@nixpkgs.nixlore.dev>
In-Reply-To: <258558.rc1372477997@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.rc1372477997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1372942440
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,138 @@
> [...]
> +    systemd.services.c2FmZQ-server = {
> +      description = "c2FmZQ is an application that can securely encrypt, store, and share files, including but not limited to pictures and videos.";
> +      documentation = [ "https://github.com/c2FmZQ/c2FmZQ" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" "network-online.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/c2FmZQ-server " + argsFormat.generate "c2FmZQ-server" cfg.settings;

I did change `mainProgram` to `c2FmZQ-server` already.
