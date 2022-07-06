From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Wed, 06 Jul 2022 00:15:23 +0000
Message-ID: <179963.rc914298253@nixpkgs.nixlore.dev>
In-Reply-To: <179963.rc913299330@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.rc913299330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r914298253
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/test.nix b/pkgs/development/tools/java/jprofiler/test.nix
> @@ -0,0 +1,8 @@
> +{ runCommand, jprofiler }:
> +
> +runCommand "jprofiler-test-run" {
> +  nativeBuildInputs = [ jprofiler ];
> +} ''
> +  diff -U3 --color=auto <((jpcontroller -n -f /dev/null 2>&1 || true) | head -n 1 ) <(echo 'No profiled JVMs found.')
> +  touch $out

This way of running `jpcontroller` forces it to load platform-related libraries via JNI and confirm that it is relinked on the right way.

To be honest this test allows to discover that:
 - on Linux is should be relinked against X11;
 - on macOS it should be done with `dontStrip = true` otherwise a signature won't pass and it fails.

The second one is tricky because UI is started and it seems working, but the real attempt to use it leads to fail.
