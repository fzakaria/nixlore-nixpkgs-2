From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mepo: 0.4.2 -> 0.5
Date: Tue, 06 Sep 2022 07:41:21 +0000
Message-ID: <189344.rc963362953@nixpkgs.nixlore.dev>
In-Reply-To: <189344.rc962339139@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev> <189344.rc962339139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344#discussion_r963362953
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -16,26 +16,53 @@
> [...]
> +    ++ lib.optional geoclueSupport geoclue2
> +    ++ lib.optional gpsdSupport gpsd;
> +
> +  patches = lib.optionals (!reportLocationToMozilla) [
> +    ./dont-report-user-location-to-mozilla-without-asking.patch
> +  ] ++ lib.optionals (!geoclueSupport) [
> +    ./dont-report-user-location-to-geoclue-without-asking.patch
> +  ];

> conditional patches are not great

What possible issues may conditional patching cause?
