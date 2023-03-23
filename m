From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/woodpecker: refactor to multi-agents setup
Date: Thu, 23 Mar 2023 17:45:07 +0000
Message-ID: <221877.rc1146570917@nixpkgs.nixlore.dev>
In-Reply-To: <221877.rc1146279395@nixpkgs.nixlore.dev>
References: <221877@nixpkgs.nixlore.dev> <221877.rc1146279395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221877#discussion_r1146570917
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
> @@ -0,0 +1,144 @@
> [...]
> +        BindReadOnlyPaths = [
> +          "-/etc/resolv.conf"
> +          "-/etc/nsswitch.conf"
> +          "-/etc/ssl/certs"
> +          "-/etc/static/ssl/certs"
> +          "-/etc/hosts"
> +          "-/etc/localtime"
> +        ];

I know I need it on my system 🙃. See https://github.com/woodpecker-ci/plugin-git/issues/65. 

I took my inspiration from the paperless module (see the TNK data downloader). So there's some prior work in nixpkgs. 

(Though I do admit that the paperless module does not use `ProtectSystem` and instead bind-mounts a temporary filesystem as the root of its services, so it makes more sense there...)

I'm still quite puzzled at what is happening in that issue I linked to, if you have a better idea of what could be going on, I'm ready to test out some other solutions.
