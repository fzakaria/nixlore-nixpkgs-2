From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Mon, 09 Jan 2023 00:20:11 +0000
Message-ID: <209192.rc1064226707@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042488@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064226707
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> [...]
> +
> +    systemd.tmpfiles.rules = [ # From $out/lib/tmpfiles.d/cockpit-tmpfiles.conf
> +      "C /run/cockpit/inactive.motd 0640 root root - ${cfg.package}/share/cockpit/motd/inactive.motd"
> +      "f /run/cockpit/active.motd   0640 root root -"
> +      "L+ /run/cockpit/motd - - - - inactive.motd"
> +    ];
> +
> +    # cockpit login doesn't work without this

It provides the PAM modules automagically that are accessible via `/run/current-system/sw/lib/security/pam_cockpit_cert.so` so modules works out of the box by the logic upstream and Nix stdenv provides.

But it only logs in users with the pam service.
