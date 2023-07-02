From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mchprs: init at 0.4.1, nixos/mchprs: init module
Date: Sun, 02 Jul 2023 21:17:49 +0000
Message-ID: <240913.rc1249785446@nixpkgs.nixlore.dev>
In-Reply-To: <240913.patch.04c830db01dc@nixpkgs.nixlore.dev>
References: <240913@nixpkgs.nixlore.dev> <240913.patch.04c830db01dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240913#discussion_r1249785446
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/mchprs.nix b/nixos/modules/services/games/mchprs.nix
> @@ -0,0 +1,343 @@
> [...]
> +
> +    systemd.services.mchprs = {
> +      description = "MCHPRS Service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/mchprs";

```suggestion
        ExecStart = "${lib.getExe cfg.package}";
```
