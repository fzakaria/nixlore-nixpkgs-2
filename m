From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sun, 17 Apr 2022 15:45:55 +0000
Message-ID: <168787.rc851773150@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r851773150
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +      ];
> +      programs =
> +        requiredPrograms
> +        ++ conditionallyRecommendedPrograms
> +        ++ lib.optionals withRecommended recommendedPrograms
> +        ++ lib.optionals withSuggested suggestedPrograms;
> +    in [
> +      "--set" "PERL5LIB" "${makePerlPath [ LWP ]}"

I don't know much about perl - I'm guessing `LWPProtocolHttps` is not necessary since hw-probe just specifies `libwww-perl` (?)
