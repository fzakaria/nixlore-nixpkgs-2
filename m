From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 19:53:08 +0000
Message-ID: <107798.rc549468525@nixpkgs.nixlore.dev>
In-Reply-To: <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev> <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#discussion_r549468525
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -148,107 +107,61 @@ in
> [...]
> +          restartTriggers = settingsFiles;
> +
> +          serviceConfig = {
> +            ExecStart = "${cfg.package}/bin/consul agent"
> +              + concatMapStrings (file: " -config-file=${file}") settingsFiles;
> +            ExecReload = "${pkgs.coreutils}/bin/kill --signal HUP $MAINPID";
> +            ExecStop = optionalString cfg.leaveOnStop "${cfg.package}/bin/consul leave";
> +            DynamicUser = cfg.dropPrivileges;

I believe that the `description` of `dropPrivileges` should now be slightly adjusted to reflect this.
