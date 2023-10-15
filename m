From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Sun, 15 Oct 2023 03:59:52 +0000
Message-ID: <243476.rc1359753185@nixpkgs.nixlore.dev>
In-Reply-To: <243476.patch.84605b10088d@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.patch.84605b10088d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1359753185
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # Let all services do their startups, wait for potential post-launch crashes & crash-restart cycles to be done
> +    # Not sure if there's a better way of awaiting this
> +    machine.sleep(10)
> +
> +    # Now check if all indicator services were brought up successfully
> +  '' + lib.strings.concatMapStringsSep "\n" (service: ''
> +    machine.wait_for_unit("${service}", "${user}")
> +  '') nodes.machine.systemd.user.targets."ayatana-indicators".wants;

you could do more sophisticated testing here using nixos-tests build in ocr and checking if a notification with a specified text actually pops up
