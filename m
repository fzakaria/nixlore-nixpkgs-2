From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Fri, 05 Mar 2021 13:58:06 +0000
Message-ID: <113994.rc588314245@nixpkgs.nixlore.dev>
In-Reply-To: <113994.rc587830110@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.rc587830110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r588314245
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
> @@ -0,0 +1,162 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Open ports in the firewall for the server.
> +        '';
> +      };
> +
> +      settings = {

I'll have a look at the RFC. But just FYI calibre-web doesn't have a configuration file. The settings listed in the module are written into sqlite DB by systemd pre-exec script (it's the only way to configure calibre-web).
