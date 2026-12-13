From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] syncyomi: 1.1.8 -> 1.9.1
Date: Sun, 13 Dec 2026 15:46:11 +0000
Message-ID: <601881.rc4904874538@nixpkgs.nixlore.dev>
In-Reply-To: <601881.patch.0da33f0e2cda@nixpkgs.nixlore.dev>
References: <601881@nixpkgs.nixlore.dev> <601881.patch.0da33f0e2cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601881#discussion_r4904874538
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213154611.TTKk96eX3DX3S_2F0d9SgvzphRn3CsciTPr-0DMjCJ0@z>

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -6,79 +6,29 @@
> [...]
>  
> -    installPhase = ''
> -      runHook preInstall
> -      cp -r dist $out
> -      runHook postInstall
> -    '';
> -  });
> +  subPackages = [ "." ];

This line also disabled the whole test suite, i suggest maybe using `excludedPackages` instead?
