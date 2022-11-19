From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: add hardening, extensible options, test
Date: Sat, 19 Nov 2022 10:10:37 +0000
Message-ID: <201521.rc1027068363@nixpkgs.nixlore.dev>
In-Reply-To: <201521.rc1027023107@nixpkgs.nixlore.dev>
References: <201521@nixpkgs.nixlore.dev> <201521.rc1027023107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201521#discussion_r1027068363
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -80,16 +97,33 @@ in {
> [...]
> -        '';
> -        StateDirectory = "alps";
> -        WorkingDirectory = "/var/lib/alps";
> +        ExecStart = "${cfg.package}/bin/alps ${escapeShellArgs cfg.args}";
>          DynamicUser = true;
> +        ## This is desirable but would restrict bindIP to 127.0.0.1
> +        #IPAddressAllow = "localhost";
> +        #IPAddressDeny = "any";

Hm, this might actually work, given that the chosen `bindIP` is not too exotic so that systemd can parse it (e.g. IPv6 zone identifiers are not supported I believe).
```suggestion
        IPAddressAllow = cfg.bindIP;
        IPAddressDeny = "any";
```
