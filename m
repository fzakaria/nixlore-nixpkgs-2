From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlistsvg: init at 1.0.2
Date: Fri, 18 Aug 2023 16:35:32 +0000
Message-ID: <247433.rc1298649206@nixpkgs.nixlore.dev>
In-Reply-To: <247433.rc1288444627@nixpkgs.nixlore.dev>
References: <247433@nixpkgs.nixlore.dev> <247433.rc1288444627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247433#discussion_r1298649206
X-GitHub-Login: pbsds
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

switched it to runCommandLocal
