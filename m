From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use attrname from nodes to refer to machines
Date: Fri, 15 Jul 2022 11:00:29 +0000
Message-ID: <181482.rc922060419@nixpkgs.nixlore.dev>
In-Reply-To: <181482.rc922042189@nixpkgs.nixlore.dev>
References: <181482@nixpkgs.nixlore.dev> <181482.rc922042189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181482#discussion_r922060419
X-GitHub-Login: Sohalt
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

Yes, after I was done with the implementation, I also thought JSON is probably cleaner. I'll try to do another pass on the weekend.
