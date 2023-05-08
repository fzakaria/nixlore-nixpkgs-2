From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Mon, 08 May 2023 16:17:12 +0000
Message-ID: <229030.rc1187632385@nixpkgs.nixlore.dev>
In-Reply-To: <229030.rc1186938937@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev> <229030.rc1186938937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1187632385
X-GitHub-Login: AndersonTorres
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

Bikeshedding Battle.

I wanna invoke @supersandro2000.

What is better?

- add the `lib.` prefix in each `lib` function 

- inherit them on the top of file (or, for that matter, in any place before they are used)
