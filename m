From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: 0.25.18 -> 0.25.21
Date: Tue, 28 Jun 2022 13:28:20 +0000
Message-ID: <179404.rc908480887@nixpkgs.nixlore.dev>
In-Reply-To: <179404.rc908437799@nixpkgs.nixlore.dev>
References: <179404@nixpkgs.nixlore.dev> <179404.rc908437799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179404#discussion_r908480887
X-GitHub-Login: bryanasdev000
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

https://media1.giphy.com/media/xT5LMzIK1AdZJ4cYW4/giphy.gif?cid=ecf05e47lwuwjsq8em2v4jae43whqiedfxg4msyi67tyyzrr&rid=giphy.gif&ct=g

Done.
