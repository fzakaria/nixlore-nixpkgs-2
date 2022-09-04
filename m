From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mepo: 0.4.2 -> 0.5
Date: Sun, 04 Sep 2022 19:07:13 +0000
Message-ID: <189344.rc962356412@nixpkgs.nixlore.dev>
In-Reply-To: <189344.rc962339016@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev> <189344.rc962339016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344#discussion_r962356412
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -16,26 +16,53 @@
> [...]
> +
> +  patches = lib.optionals (!reportLocationToMozilla) [
> +    ./dont-report-user-location-to-mozilla-without-asking.patch
> +  ] ++ lib.optionals (!geoclueSupport) [
> +    ./dont-report-user-location-to-geoclue-without-asking.patch
> +  ];
> +
> +  postPatch = lib.optionalString gpsdSupport ''

Implemented in 3e2f19b8a8a2
