From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: add config option for disabling analytics
Date: Wed, 31 Mar 2021 22:41:51 +0000
Message-ID: <97361.rc605265913@nixpkgs.nixlore.dev>
In-Reply-To: <97361.patch.28ed298dcdaf@nixpkgs.nixlore.dev>
References: <97361@nixpkgs.nixlore.dev> <97361.patch.28ed298dcdaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97361#discussion_r605265913
X-GitHub-Login: sternenseemann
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

This should be `optionalAttrs`, right?
