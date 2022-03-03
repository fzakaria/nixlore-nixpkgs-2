From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: fix flaky cntr test
Date: Thu, 03 Mar 2022 10:34:32 +0000
Message-ID: <162582.rc818523613@nixpkgs.nixlore.dev>
In-Reply-To: <162582.patch.126ce87b0c7e@nixpkgs.nixlore.dev>
References: <162582@nixpkgs.nixlore.dev> <162582.patch.126ce87b0c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162582#discussion_r818523613
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cntr.nix b/nixos/tests/cntr.nix
> @@ -28,10 +28,16 @@ let
>        testScript = ''
>          start_all()
>          ${backend}.wait_for_unit("${backend}-nginx.service")
> -        result = ${backend}.wait_until_succeeds(
> -            "cntr attach -t ${backend} nginx sh -- -c 'curl localhost | grep Hello'"
> +        ${backend}.wait_for_open_port(8181)
> +        # For some reason, the cntr command hangs when run without the &.
> +        # As such, we have to do some messy things to ensure we check the exitcode and output in a race-condition-safe manner

This seems weird. Maybe something with the terminal changed in our nixos tests?
Can you also open up an issue in cntr itself? Should be fine to merge this though in the meantime.
