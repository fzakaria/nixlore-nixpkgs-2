From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.auditok: init at 0.1.5
Date: Fri, 01 Sep 2023 14:54:40 +0000
Message-ID: <252715.rc1313144761@nixpkgs.nixlore.dev>
In-Reply-To: <252715.rc1312673665@nixpkgs.nixlore.dev>
References: <252715@nixpkgs.nixlore.dev> <252715.rc1312673665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252715#discussion_r1313144761
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -852,6 +852,8 @@ self: super: with self; {
>      inherit (pkgs.darwin.apple_sdk.frameworks) AudioToolbox AudioUnit CoreServices;
>    };
>  
> +  auditok_0_1_5 = callPackage ../development/python-modules/auditok_0_1_5 { };

To clarify, you're suggesting I bump this package to 0.2.0 and then inline an override for 0.1.5 into the `ffsubsync` package?

This would require me to package [genty](https://pypi.org/project/genty/) first in a separate PR, since 0.2.0 depends on it for tests. I could do this, but it feels a bit weird to maintain that when it isn't used by anything.
