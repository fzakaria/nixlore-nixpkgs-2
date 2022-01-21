From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: make GIO_EXTRA_MODULES a session variable, take two
Date: Fri, 21 Jan 2022 03:11:26 +0000
Message-ID: <151105.rc789319438@nixpkgs.nixlore.dev>
In-Reply-To: <151105.rc789313886@nixpkgs.nixlore.dev>
References: <151105@nixpkgs.nixlore.dev> <151105.rc789313886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151105#discussion_r789319438
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -109,6 +109,12 @@ in
>        # Allow very slow start
>        DefaultTimeoutStartSec=300
>      '';
> +    systemd.user.extraConfig = ''
> +      # Don't clobber the console with duplicate systemd messages.
> +      ShowStatus=no

They're not inherited, I checked in a VM and the TimeoutStart was 90 seconds, hence the failure on aarch64.

Also it seems like ShowStatus actually only applies to the system manager.
