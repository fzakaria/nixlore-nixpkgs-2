From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: 0.14 -> 0.15, add update-script
Date: Thu, 07 Oct 2021 19:43:26 +0000
Message-ID: <140702.rc724480680@nixpkgs.nixlore.dev>
In-Reply-To: <140702.patch.3ff3ec989cd9@nixpkgs.nixlore.dev>
References: <140702@nixpkgs.nixlore.dev> <140702.patch.3ff3ec989cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140702#discussion_r724480680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -22,4 +22,10 @@ buildPythonApplication rec {
> [...]
>      maintainers = with maintainers; [ jdbaldry ];
>    };
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;
> +    };
> +  };

First this belongs before meta because meta is always last and second you can just use nix-update which does not require any code changes.
