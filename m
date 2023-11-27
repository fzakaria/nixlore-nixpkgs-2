From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Mon, 27 Nov 2023 12:07:29 +0000
Message-ID: <243476.rc1406065722@nixpkgs.nixlore.dev>
In-Reply-To: <243476.patch.84605b10088d@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.patch.84605b10088d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1406065722
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    # MATE relies on XDG autostart to bring up the indicators.
> +    # Not sure *when* XDG autostart fires them up, and awaiting pgrep success seems to misbehave?
> +    machine.sleep(10)
> +
> +    # Now check if all indicators were brought up successfully, and kill them for later
> +  '' + (runCommandPerIndicatorService (service: let serviceExec = builtins.replaceStrings [ "." ] [ "-" ] service; in ''
> +    machine.succeed("pgrep -f ${serviceExec}")

Is it possible to await this with timeout or retry n times? If so then the `sleep(10)` above is sufficient.
