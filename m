From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsgi: run with capabilities instead of root
Date: Tue, 08 Dec 2020 21:08:27 +0000
Message-ID: <106082.rc538808632@nixpkgs.nixlore.dev>
In-Reply-To: <106082.rc537964340@nixpkgs.nixlore.dev>
References: <106082@nixpkgs.nixlore.dev> <106082.rc537964340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106082#discussion_r538808632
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

Ah the privileges are only granted to a master process and not propagated to children processes? I thought `AmbientCapabilities` are propagated to children... 🤔
