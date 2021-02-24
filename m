From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Wed, 24 Feb 2021 07:06:29 +0000
Message-ID: <113994.rc581678508@nixpkgs.nixlore.dev>
In-Reply-To: <113994.rc581262864@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.rc581262864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r581678508
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +      dataDir = mkOption {
> +        type = types.str;
> +        default = "calibre-web";
> +        description = ''
> +          The directory below <filename>/var/lib</filename> where Calibre-Web stores its data.
> +        '';
> +      };

> Shouldn't the full path be configurable?

I've looked through various modules and they use both approaches. Some use systemd `StateDirectory`, which implies that the directory is below `/var/lib`; some allow to configure full path. The benefit of `StateDirectory` is that systemd ensures that the directory exists and has correct user/group/permissions before starting the service. So I like it better.
