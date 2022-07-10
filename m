From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Sun, 10 Jul 2022 21:11:21 +0000
Message-ID: <181013.rc917447127@nixpkgs.nixlore.dev>
In-Reply-To: <181013.rc917443127@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.rc917443127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r917447127
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,180 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = "${pkgs.peroxide}/bin/peroxide -log-file=${cfg.stateDir}/peroxide.log";

OK, I'll make it a module option, but I'm not sure what you mean by "and rather be in path."
