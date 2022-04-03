From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeskeyfind: init at 1.0
Date: Sun, 03 Apr 2022 14:22:20 +0000
Message-ID: <166420.rc841230101@nixpkgs.nixlore.dev>
In-Reply-To: <166420.rc841129735@nixpkgs.nixlore.dev>
References: <166420@nixpkgs.nixlore.dev> <166420.rc841129735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166420#discussion_r841230101
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aeskeyfind/default.nix b/pkgs/tools/security/aeskeyfind/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp aeskeyfind $out/bin
> +    runHook postInstall
> +  '';

You're right, the binary is not in the source. So somehow it is being compiled. I guess that using to the Makefile is the default of the buildPhase. In conclusion this is solved.
