From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fwupd: 1.8.10 -> 1.8.12
Date: Wed, 01 Mar 2023 12:51:45 +0000
Message-ID: <218459.rc1121679145@nixpkgs.nixlore.dev>
In-Reply-To: <218459.rc1118126874@nixpkgs.nixlore.dev>
References: <218459@nixpkgs.nixlore.dev> <218459.rc1118126874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218459#discussion_r1121679145
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -265,6 +271,14 @@ let
> [...]
> +
> +      # Device tests use device emulation and need to download emulation data from
> +      # the internet, which does not work on our test VMs.
> +      # It's probably better to disable these tests for NixOS by setting
> +      # the device-tests directory to /dev/null.
> +      # For more info on device emulation, see:
> +      #   https://github.com/fwupd/fwupd/blob/eeeac4e9ba8a6513428b456a551bffd95d533e50/docs/device-emulation.md
> +      sed -i "s:join_paths(datadir, 'fwupd', 'device-tests'):'/dev/null':" data/installed-tests/meson.build

Although the tests are supposed to be skipped when the data is not available according to https://github.com/fwupd/fwupd/blob/eeeac4e9ba8a6513428b456a551bffd95d533e50/docs/device-emulation.md

Not sure how relevant they are for us. Will defer to you.
