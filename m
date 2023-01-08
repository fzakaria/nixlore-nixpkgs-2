From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Sun, 08 Jan 2023 02:49:06 +0000
Message-ID: <208333.rc1064073608@nixpkgs.nixlore.dev>
In-Reply-To: <208333.rc1064072129@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.rc1064072129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1064073608
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      curl
> +      gnugrep
> +      gnused
> +      iproute2
> +      jq
> +      wireguard-tools
> +    ];
> +    execer = [

I tend to treat all applications as black boxes and my goal with this whole process, especially the move to resholve, is to be explicit about dependencies; thus if you want a shell alias to propagate into wgnord, I would expect a user would use a derivation to do it: (or use an officially exposed flag or env var defined by the upstream tool)
```nix
pkgs.wgnord.override { curl = pkgs.curlWithGnuTls; }
```
