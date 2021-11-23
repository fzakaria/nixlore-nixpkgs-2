From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Tue, 23 Nov 2021 13:04:30 +0000
Message-ID: <146909.rc755103036@nixpkgs.nixlore.dev>
In-Reply-To: <146909.rc753857979@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.rc753857979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r755103036
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
> @@ -0,0 +1,206 @@
> [...]
> +      }
> +    )) eachSite;
> +
> +  }
> +
> +  {
> +    systemd.tmpfiles.rules = flatten (mapAttrsToList (hostName: cfg: [
> +      "d '${stateDir hostName}' 0750 ${user} ${webserver.group} - -"

I'll have to symlink the stateDir, not yet implemented :)
