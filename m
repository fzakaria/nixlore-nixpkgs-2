From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: make GIO_EXTRA_MODULES a session variable, take two
Date: Fri, 21 Jan 2022 03:06:31 +0000
Message-ID: <151105.rc789317054@nixpkgs.nixlore.dev>
In-Reply-To: <151105.rc789313886@nixpkgs.nixlore.dev>
References: <151105@nixpkgs.nixlore.dev> <151105.rc789313886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151105#discussion_r789317054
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

Sorry, did not notice it in the unexpanded diff. I would half expect the user values to be inherited :woman_shrugging:

Not sure if it should be there for system in the first place. The introducing commit https://github.com/ncfavier/nixpkgs/commit/eab25b104ad12b75a8b9a41ce3ac8b3b931144ef does not have much context.
