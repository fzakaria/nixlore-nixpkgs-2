From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsgi: run with capabilities instead of root
Date: Tue, 08 Dec 2020 09:34:22 +0000
Message-ID: <106082.rc538179288@nixpkgs.nixlore.dev>
In-Reply-To: <106082.rc537964340@nixpkgs.nixlore.dev>
References: <106082@nixpkgs.nixlore.dev> <106082.rc537964340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106082#discussion_r538179288
X-GitHub-Login: rnhmjoj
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

I'm not how it could be worse than running as root: when root it will have the equivalent of CAP_SYS_ADMIN which includes rw access to all userspace memory and kernel mode code execution (via eBPF).
Note that these capabilities are only granted to the "emperor", which is basically a master process responsible of setting up "vassals". The vassals run as separate users after dropping privileges, including any capability, unless explicitely configured.
