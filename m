From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tlsprofiler: init at 1.0
Date: Tue, 14 Sep 2021 04:20:58 +0000
Message-ID: <91380.rc707897249@nixpkgs.nixlore.dev>
In-Reply-To: <91380.patch.077d3918a7ab@nixpkgs.nixlore.dev>
References: <91380@nixpkgs.nixlore.dev> <91380.patch.077d3918a7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91380#discussion_r707897249
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tlsprofiler/default.nix b/pkgs/development/python-modules/tlsprofiler/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      patches = [
> +        # Apply upstream patch to update expired cert chain
> +        ./nassl-0001-Fix-test.patch
> +      ];
> +    }
> +  );
> +  sslyzeTlsprofiler = (sslyze.override { nassl = nasslTlsprofiler; }).overrideAttrs (
> +    oldAttrs: rec {

Why is `rec` needed?
