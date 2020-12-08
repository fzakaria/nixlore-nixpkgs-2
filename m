From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsgi: run with capabilities instead of root
Date: Tue, 08 Dec 2020 01:35:05 +0000
Message-ID: <106082.rc537964340@nixpkgs.nixlore.dev>
In-Reply-To: <106082.patch.c00240e41e89@nixpkgs.nixlore.dev>
References: <106082@nixpkgs.nixlore.dev> <106082.patch.c00240e41e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106082#discussion_r537964340
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/uwsgi.nix b/nixos/modules/services/web-servers/uwsgi.nix
> @@ -5,11 +5,24 @@ with lib;
> [...]
> +    [
> +      # spawn other user processes
> +      "CAP_SETUID" "CAP_SETGID"
> +      "CAP_SYS_CHROOT"
> +      # transfer capabilities
> +      "CAP_SETPCAP"
> +      # create other user sockets
> +      "CAP_CHOWN"

As someone who doesn't know much about `uwsgi` please forgive me if this is a stupid question, but won't granting `CAP_CHOWN` generally introduce more risk than running the `master` process as `root`? If you grant `CAP_CHOWN` to this process then the process will **always** be able to `chown` anything, even when running scripts which were intended to run without such privileges... won't it?
