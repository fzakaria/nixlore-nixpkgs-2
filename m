From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Tue, 24 Jan 2023 16:37:34 +0000
Message-ID: <209192.rc1085591744@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042565@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1085591744
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> [...]
> +        # RUNTIME_DIRECTORY = "/run/cockpit/tls";
> +      };
> +      serviceConfig = {
> +        RuntimeDirectory="cockpit/tls";
> +        ExecStartPre=[
> +          # cockpit-tls runs in a more constrained environment, these + means that these commands
> +          # will run with full privilege instead of inside that constrained environment
> +          "+${pkgs.coreutils}/bin/mkdir -p $RUNTIME_DIRECTORY"

I just discovered that systemd does this automatically, so no need of this line
