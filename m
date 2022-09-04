From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mepo: 0.4.2 -> 0.5
Date: Sun, 04 Sep 2022 19:22:14 +0000
Message-ID: <189344.rc962358141@nixpkgs.nixlore.dev>
In-Reply-To: <189344.rc962339139@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev> <189344.rc962339139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344#discussion_r962358141
X-GitHub-Login: ghost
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

On second thought: inventing our own environment variable for this is a bad idea.  When/if upstream gets around to responding to the bug filed about this being a bad idea for default behavior, they will create their own mechanism for opting in/out of this.  Then we'd either have to support the nixpkgs-specific environment variable forever (yuck) or have a breaking change with a really bad silent failure behavior.

So, I don't think inventing an environment variable is a great idea.

I think the only option for deconditionalizing the patches is to remove the options and apply the patches unconditionally.  This preserves the 0.4 behavior (never report the user's location to third parties).

I've implemented this in 926f3e6429a7.
