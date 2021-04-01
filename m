From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: add config option for disabling analytics
Date: Thu, 01 Apr 2021 02:08:06 +0000
Message-ID: <97361.rc605330405@nixpkgs.nixlore.dev>
In-Reply-To: <97361.rc605265913@nixpkgs.nixlore.dev>
References: <97361@nixpkgs.nixlore.dev> <97361.rc605265913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97361#discussion_r605330405
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -139,8 +150,12 @@ in {
>        wantedBy = [ "multi-user.target" ];
>        path = (with pkgs; [ curl gawk which ]) ++ lib.optional cfg.python.enable
>          (pkgs.python3.withPackages cfg.python.extraPackages);
> +      environment = {
> +        PYTHONPATH = "${cfg.package}/libexec/netdata/python.d/python_modules";
> +      } // lib.optionalArgs (!cfg.enableAnalyticsReporting) {

bah, yeah, committed the wrong thing
