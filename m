From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 20:01:17 +0000
Message-ID: <101071.rc583127099@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583127099
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/includes.nix b/nixos/modules/security/apparmor/includes.nix
> @@ -0,0 +1,301 @@
> [...]
> +    alias /usr -> /run/current-system/sw,
> +  '';
> +  "abstractions/audio" = ''
> +    include "${pkgs.apparmor-profiles}/etc/apparmor.d/abstractions/audio"
> +    ${etcRule "asound.conf"}
> +    ${etcRule "esound/esd.conf"}
> +    ${etcRule "libao.conf"}
> +    ${etcRule {path="pulse"; trail="/";}}

Again the common style here is to add spaces around the equals signs. Would serve readability.
