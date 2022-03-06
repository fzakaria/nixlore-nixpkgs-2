From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: systemd service hardening
Date: Sun, 06 Mar 2022 23:47:36 +0000
Message-ID: <163030.rc820306726@nixpkgs.nixlore.dev>
In-Reply-To: <163030.rc820284751@nixpkgs.nixlore.dev>
References: <163030@nixpkgs.nixlore.dev> <163030.rc820284751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163030#discussion_r820306726
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -291,6 +291,17 @@ in
> [...]
> +        SystemCallFilter = [
> +          "~@debug"
> +          "~@mount"
> +          "~@privileged"
> +          "~@cpu-emulation"
> +          "~@obsolete"
> +        ];
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" "AF_NETLINK" ];

Done!
