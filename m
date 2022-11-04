From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm-mobile-greeter: init at 2022-10-30
Date: Fri, 04 Nov 2022 09:09:53 +0000
Message-ID: <199154.rc1013775528@nixpkgs.nixlore.dev>
In-Reply-To: <199154.patch.32b67fe06229@nixpkgs.nixlore.dev>
References: <199154@nixpkgs.nixlore.dev> <199154.patch.32b67fe06229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199154#discussion_r1013775528
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-mobile-greeter/default.nix b/pkgs/applications/display-managers/lightdm-mobile-greeter/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      $out/share/applications/lightdm-mobile-greeter.desktop \
> +      --replace lightdm-mobile-greeter $out/bin/lightdm-mobile-greeter
> +  '';
> +
> +  passthru.xgreeters = linkFarm "lightdm-mobile-greeter-xgreeters" [{
> +    path = "${lightdm-mobile-greeter}/share/applications/lightdm-mobile-greeter.desktop";
> +    name = "lightdm-mobile-greeter.desktop";
> +  }];

Is it possible to follow upstream's [Makefile](https://git.raatty.club/raatty/lightdm-mobile-greeter/src/commit/8c8d6dfce62799307320c8c5a1f0dd5c8c18e4d3/Makefile#L11) and install the desktop files in `$out/share/xgreeters` instead? That sounds like a more commonly used path for lightdm greeters.
