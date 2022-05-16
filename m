From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.6.1 -> 0.7.0
Date: Mon, 16 May 2022 13:01:17 +0000
Message-ID: <173027.rc873698168@nixpkgs.nixlore.dev>
In-Reply-To: <173027.patch.87369473fa4d@nixpkgs.nixlore.dev>
References: <173027@nixpkgs.nixlore.dev> <173027.patch.87369473fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173027#discussion_r873698168
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
> @@ -1,39 +1,29 @@
> [...]
> +  ];
>  
> -  installPhase = ''
> -    runHook preInstall
> -    install -D bin/notary $out/bin/notary
> -    runHook postInstall
> -  '';
> +  tags = [ "pkcs11" ];

maybe make `"pkcs11"` default enabled but possible to opt out of?

see cosign https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/cosign/default.nix#L27
