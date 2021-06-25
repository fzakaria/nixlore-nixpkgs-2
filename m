From: "voanhduy1512" <voanhduy1512@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lima: init at 0.4.0
Date: Fri, 25 Jun 2021 10:43:08 +0000
Message-ID: <128052.rc658670972@nixpkgs.nixlore.dev>
In-Reply-To: <128052.rc658647641@nixpkgs.nixlore.dev>
References: <128052@nixpkgs.nixlore.dev> <128052.rc658647641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128052#discussion_r658670972
X-GitHub-Login: voanhduy1512
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ qemu ]}
> +    installShellCompletion --cmd limactl \
> +      --bash <($out/bin/limactl completion bash)
> +    runHook postInstall
> +  '';
> +
> +  installPhaseCheck = ''
> +    $out/bin/limactl prune 2>&1

btw, i used that check because that's what they use in their homebrew package
