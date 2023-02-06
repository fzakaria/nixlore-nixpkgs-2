From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Mon, 06 Feb 2023 21:50:25 +0000
Message-ID: <210902.rc1097957525@nixpkgs.nixlore.dev>
In-Reply-To: <210902.patch.2d8e156a59f1@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev> <210902.patch.2d8e156a59f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#discussion_r1097957525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tvbrowser/test.nix b/pkgs/applications/misc/tvbrowser/test.nix
> @@ -0,0 +1,40 @@
> [...]
> +    name = "tvbrowser-test-script";
> +    runtimeInputs = [ xorg.xwininfo tvbrowser ];
> +    text = ''
> +      function find_tvbrowser_windows {
> +          for window_name in java tvbrowser-TVBrowser 'Setup assistant' ; do
> +              grep -q "$window_name" "$1"  ||  return 1
> +          done
> +      }

We use 2 spaces unless the file is a shellscript, so not for shellscripts in nix files.
