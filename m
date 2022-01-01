From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Sat, 01 Jan 2022 18:39:06 +0000
Message-ID: <152957.rc777129134@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc777055159@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc777055159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r777129134
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +        "opensfm/test/test_pairs_selection.py"
> +      ];
> +      disabledTests = [
> +        "test_run_all"
> +      ];
> +      outputs = [ "out" "viewer" ];
> +      postInstall = ''
> +        cp --no-preserve=mode -r ./viewer/ $viewer

@SuperSandro2000 I'm copying this path from the source directory, not from `$out`. I've tried `moveToOutput` and it only seems to handle paths in other outputs.

By the way, there seems to be no error handling in that function. When it didn't find any matches for the `viewer/` pattern it silently proceeded with the build and the first error I got was that the `$viewer` output was expected but hasn't been created by the build
