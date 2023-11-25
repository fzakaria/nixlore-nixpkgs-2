From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waagent: update to 2.8.0.11
Date: Sat, 25 Nov 2023 21:37:22 +0000
Message-ID: <206974.rc1405238212@nixpkgs.nixlore.dev>
In-Reply-To: <206974.rc1405237849@nixpkgs.nixlore.dev>
References: <206974@nixpkgs.nixlore.dev> <206974.rc1405237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206974#discussion_r1405238212
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
> @@ -1,51 +1,10 @@
> [...]
> -    configurePhase = false;
> -    buildPhase = false;
> -
> -    installPhase = ''
> -      substituteInPlace config/99-azure-product-uuid.rules \
> -          --replace /bin/chmod "${coreutils}/bin/chmod"
> -      mkdir -p $out/lib/udev/rules.d
> -      cp config/*.rules $out/lib/udev/rules.d

@asmundo I believe currently the `udev` rules do not take effect because of this PR. See https://github.com/NixOS/nixpkgs/pull/266310#issuecomment-1826419505
