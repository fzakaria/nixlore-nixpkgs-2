From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runme: init at 1.2.1
Date: Thu, 25 May 2023 20:47:24 +0000
Message-ID: <233898.rc1205989322@nixpkgs.nixlore.dev>
In-Reply-To: <233898.patch.2abb67c0ecb9@nixpkgs.nixlore.dev>
References: <233898@nixpkgs.nixlore.dev> <233898.patch.2abb67c0ecb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233898#discussion_r1205989322
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/runme/default.nix b/pkgs/development/tools/misc/runme/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  # version test assumes `ldflags` is unspecified
> +  preCheck = ''
> +    unset ldflags
> +  '';
> +
> +  postInstall = ''
> +    installShellCompletion --cmd runme \
> +      --bash <($out/bin/runme completion bash) \

Probably behind `stdenv.buildPlatform.canExecute stdenv.hostPlatform`?
