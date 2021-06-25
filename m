From: "voanhduy1512" <voanhduy1512@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lima: init at 0.4.0
Date: Fri, 25 Jun 2021 11:17:54 +0000
Message-ID: <128052.rc658688425@nixpkgs.nixlore.dev>
In-Reply-To: <128052.rc658647641@nixpkgs.nixlore.dev>
References: <128052@nixpkgs.nixlore.dev> <128052.rc658647641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128052#discussion_r658688425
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

You're right, just now I tested on nixos and not macos. Building on macos gives the same error
