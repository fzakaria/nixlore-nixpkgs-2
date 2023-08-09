From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlistsvg: init at 1.0.2
Date: Wed, 09 Aug 2023 12:59:29 +0000
Message-ID: <247433.rc1288444627@nixpkgs.nixlore.dev>
In-Reply-To: <247433.patch.99666692e551@nixpkgs.nixlore.dev>
References: <247433@nixpkgs.nixlore.dev> <247433.patch.99666692e551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247433#discussion_r1288444627
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/netlistsvg/default.nix b/pkgs/applications/science/logic/netlistsvg/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    # Integration test: Synthesize a circuit from hdl and generate a diagram
> +    yosys -p "prep -top helloworld -flatten; aigmap; write_json circuit.json" ${./test.v}
> +    $out/bin/netlistsvg circuit.json -o circuit.svg
> +    test -s circuit.svg
> +
> +    runHook preInstallCheck
> +  '';

This probably belongs in `passthrough.tests` instead, since it's not part of the source's tests: https://nixos.org/manual/nixpkgs/stable/#ssec-installCheck-phase
