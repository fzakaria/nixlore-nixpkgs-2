From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Mon, 22 Nov 2021 22:15:34 +0000
Message-ID: <146905.rc754675151@nixpkgs.nixlore.dev>
In-Reply-To: <146905.patch.4e1556ed4d43@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev> <146905.patch.4e1556ed4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#discussion_r754675151
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
> @@ -34,35 +34,44 @@ let
>        };
>        enableOCR = true;
>        testScript = ''
> +        @failure_mode
> +        def codium_running():
> +            machine.succeed('pgrep -x codium')

This reads a bit weird, as if the existence of a codium process is a failure mode.
