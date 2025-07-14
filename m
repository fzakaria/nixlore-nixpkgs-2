From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyradiomics: init at 3.1.0
Date: Mon, 14 Jul 2025 14:32:44 +0000
Message-ID: <244537.rc2205098828@nixpkgs.nixlore.dev>
In-Reply-To: <244537.rc2198401110@nixpkgs.nixlore.dev>
References: <244537@nixpkgs.nixlore.dev> <244537.rc2198401110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244537#discussion_r2205098828
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyradiomics/default.nix b/pkgs/development/python-modules/pyradiomics/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "lung1_shape2D-original_shape2D"
> +    "lung2_shape2D-original_shape2D"
> +  ];
> +  # note the above elements of disabledTests are patterns, not exact tests,
> +  # so simply setting `disabledTests` does not suffice:
> +  pytestFlagsArray = [
> +    "-k '${toString (lib.intersperse "and" (lib.forEach disabledTests (t: "not ${t}")))}'"
> +  ];

Sorry, I can't remember exactly what I was thinking, maybe I tried using disabledTests and misdiagnosed some issue at the time? Doesn't seem worth worrying about now, probably.
