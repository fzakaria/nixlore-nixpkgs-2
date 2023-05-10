From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Wed, 10 May 2023 13:18:56 +0000
Message-ID: <229030.rc1189900209@nixpkgs.nixlore.dev>
In-Reply-To: <229030.rc1186938937@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev> <229030.rc1186938937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1189900209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
> @@ -40,10 +36,10 @@ in {
> [...]
> -      systemd.services.gitlab.serviceConfig.Restart = mkForce "no";
> -      systemd.services.gitlab-workhorse.serviceConfig.Restart = mkForce "no";
> -      systemd.services.gitaly.serviceConfig.Restart = mkForce "no";
> -      systemd.services.gitlab-sidekiq.serviceConfig.Restart = mkForce "no";
> +      systemd.services.gitlab.serviceConfig.Restart = lib.mkForce "no";
> +      systemd.services.gitlab-workhorse.serviceConfig.Restart = lib.mkForce "no";
> +      systemd.services.gitaly.serviceConfig.Restart = lib.mkForce "no";
> +      systemd.services.gitlab-sidekiq.serviceConfig.Restart = lib.mkForce "no";

Prefixing lib here is totally fine IMO and better than maintaining an inherit list. In question just remove this change and we can merge the other things.
