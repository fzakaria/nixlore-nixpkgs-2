From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 14 Jul 2021 03:38:24 +0000
Message-ID: <124055.rc669256293@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.204d1b693fa7@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.204d1b693fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r669256293
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  mixFodDeps = beamPackages.fetchMixDeps {
> +    pname = "${pname}-deps";
> +    inherit src version;
> +    sha256 = "18h3hs69nw06msvs3nnymf6p94qd3x1f4d2zawqriy9fr5fz7zx6";
> +
> +    # We need ecto 3.6 as this version checks whether the database exists before
> +    # trying to create it. The creation attempt would always require super-user privileges
> +    # and since 3.6 this isn't the case anymore.

This patch breaks plausible for me:

* https://github.com/NixOS/nixpkgs/pull/130062#issuecomment-879559948
* https://github.com/NixOS/nixpkgs/pull/130062/commits/1656e8eb0de75cbfcc5006169a1ef4cf6140ca15
