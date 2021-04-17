From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Sat, 17 Apr 2021 12:44:13 +0000
Message-ID: <119702.rc615251090@nixpkgs.nixlore.dev>
In-Reply-To: <119702.patch.125ef20bb0b6@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.patch.125ef20bb0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r615251090
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -46,6 +46,11 @@ rec {
>        sha256 = "0kf27ykw6cjlpyr47nqad5hvpc1sza8x4lpnprwksd70y9hjs40g";
>      };
>  
> +    # upstream recommendation
> +    postPatch = ''
> +      sed -i 's/^\(\s*plover = plover.\)main:main$/\1dist_main:main/' setup.cfg

with this change plover still works in a nix-shell
but fails to start in my environment
