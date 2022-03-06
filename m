From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Sun, 06 Mar 2022 21:09:48 +0000
Message-ID: <162535.rc820287336@nixpkgs.nixlore.dev>
In-Reply-To: <162535.rc819118888@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.rc819118888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r820287336
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/corosync/default.nix b/nixos/modules/services/cluster/corosync/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +      }
> +    '';
> +
> +    systemd.tmpfiles.rules = [
> +      "d /var/lib/corosync 0700 root root -"
> +    ];
> +
> +    systemd.services.corosync = {

Without any hardening and running as root I'd call that a pretty okay service. There's a lot to improve on.
