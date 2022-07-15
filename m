From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use attrname from nodes to refer to machines
Date: Fri, 15 Jul 2022 10:32:51 +0000
Message-ID: <181482.rc922042189@nixpkgs.nixlore.dev>
In-Reply-To: <181482.patch.998380da7ffb@nixpkgs.nixlore.dev>
References: <181482@nixpkgs.nixlore.dev> <181482.patch.998380da7ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181482#discussion_r922042189
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -160,7 +157,9 @@ rec {
>          # set defaults through environment
>          # see: ./test-driver/test-driver.py argparse implementation
>          wrapProgram $out/bin/nixos-test-driver \
> -          --set startScripts "''${vmStartScripts[*]}" \
> +          --set startScripts "${lib.concatStringsSep "," (lib.mapAttrsToList
> +            (name: machine: "${name}=${machine.config.system.build.vm}/bin/run-${machine.config.system.name}-vm")
> +            nodes)}" \

Perhaps passing this as JSON is a little cleaner, especially on the python side.
