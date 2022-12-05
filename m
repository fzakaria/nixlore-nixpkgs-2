From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Mon, 05 Dec 2022 20:48:59 +0000
Message-ID: <193216.rc1040081140@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc997377399@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc997377399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040081140
X-GitHub-Login: SuperSandro2000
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

Then this is not quite right. platforms.arm is an alias to the following ``[ "armv7a-darwin" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "arm-none" "armv6l-none" ]`` and platforms.x85_64 is one to ``[ "x86_64-cygwin" "x86_64-darwin" "x86_64-freebsd13" "x86_64-genode" "x86_64-solaris" "x86_64-linux" "x86_64-netbsd" "x86_64-none" "x86_64-openbsd" "x86_64-redox" "x86_64-windows" ]``.

but in nixpkgs we do not generally limit packages to the exact platforms anyway because mostly only linux and darwin matter. I would suggest to set this to platforms.linux.
