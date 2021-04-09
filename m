From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Fri, 09 Apr 2021 03:13:49 +0000
Message-ID: <117591.rc610314981@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc601898891@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc601898891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r610314981
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -0,0 +1,137 @@
> [...]
> + */
> +#define __NDK_BUILD__ 7026061
> +
> +/**
> + * Set to 1 if this is a canary build, 0 if not.
> + */
> +#define __NDK_CANARY__ 0
> +END

Actually, I think it might be still better to put them in Nix (even if they are just `let`-bound with the package and not put in `targetPlatform`) just so people are more likely to remember to update them.
