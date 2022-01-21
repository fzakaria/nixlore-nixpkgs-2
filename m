From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: make GIO_EXTRA_MODULES a session variable, take two
Date: Fri, 21 Jan 2022 02:59:40 +0000
Message-ID: <151105.rc789313886@nixpkgs.nixlore.dev>
In-Reply-To: <151105.patch.a298b23c10d7@nixpkgs.nixlore.dev>
References: <151105@nixpkgs.nixlore.dev> <151105.patch.a298b23c10d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151105#discussion_r789313886
X-GitHub-Login: jtojnar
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

Won’t this make it harder to see the process status from logs?
