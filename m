From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: 0.25.18 -> 0.25.21
Date: Tue, 28 Jun 2022 12:47:59 +0000
Message-ID: <179404.rc908437799@nixpkgs.nixlore.dev>
In-Reply-To: <179404.patch.83562c61752b@nixpkgs.nixlore.dev>
References: <179404@nixpkgs.nixlore.dev> <179404.patch.83562c61752b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179404#discussion_r908437799
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
> @@ -1,28 +1,43 @@
> [...]
>    preCheck = "export HOME=$(mktemp -d)";
>  
>    # TODO investigate why some config tests are failing
>    doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/k9s version | grep ${version} > /dev/null
> +  '';

What about using `testVersion` instead 🤔 ?
