From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Thu, 22 Dec 2022 10:05:34 +0000
Message-ID: <181013.rc1055295063@nixpkgs.nixlore.dev>
In-Reply-To: <181013.rc1055054708@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.rc1055054708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r1055295063
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,103 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "peroxide";
> +        ConfigurationDirectory = "peroxide";
> +        ConfigurationDirectoryMode = "0750";
> +        LogsDirectory = "peroxide";

> You're missing [log rotation](https://github.com/ljanyst/peroxide/blob/master/peroxide.logrotate).

How should that be set in a NixOS module?
