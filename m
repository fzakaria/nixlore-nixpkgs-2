From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 09:40:04 +0000
Message-ID: <193216.rc1040722845@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc997377399@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc997377399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040722845
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nimbus/default.nix b/pkgs/applications/blockchains/nimbus/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      While it's optimised for embedded systems and resource-restricted devices --
> +      including Raspberry Pis, its low resource usage also makes it an excellent choice
> +      for any server or desktop (where it simply takes up fewer resources).
> +    '';
> +    branch = "stable";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ jakubgs ];
> +    platforms = with platforms; x86_64 ++ arm ++ aarch64;

I've added explicit list of platforms we consider stable as an argument:
https://github.com/NixOS/nixpkgs/blob/0bee3dfaaf5c28bfa9ce61c2b5a4c0db0403c69c/pkgs/applications/blockchains/nimbus/default.nix#L11-L16
So people can override them if they want to. But considering this software can lose you money if a weird bug is encountered we recommend sticking to what we're properly testing.
