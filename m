From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] func: init at 1.7.0
Date: Fri, 28 Oct 2022 12:56:17 +0000
Message-ID: <197996.rc1008035107@nixpkgs.nixlore.dev>
In-Reply-To: <197996.rc1007798988@nixpkgs.nixlore.dev>
References: <197996@nixpkgs.nixlore.dev> <197996.rc1007798988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197996#discussion_r1008035107
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/func/default.nix b/pkgs/applications/networking/cluster/func/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    installShellCompletion --cmd func \
> +      --bash <($out/bin/func completion bash) \
> +      --zsh <($out/bin/func completion zsh)
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/func version | grep ${version} > /dev/null

I think I fixed this, `nix-build -A func.tests` passed. Based on the Kyverno example, I added `testers` and `func` to the input attrset of this derivation.
