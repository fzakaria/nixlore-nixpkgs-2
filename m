From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 24 Oct 2023 02:02:17 +0000
Message-ID: <231951.rc1369464543@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1356076919@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1356076919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1369464543
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeCheckInputs = [
> +    binutils-unwrapped
> +    sbsigntool
> +  ];
> +
> +  passthru = {
> +    stub = uefiPkgs.lanzaboote-stub;
> +  };

This will cause semi-wrapping or leak of how the build should happen in the NixOS module (if you do no wrapping at all in the package definition), I suppose what you are saying is that either case is fine.
