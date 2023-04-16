From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sun, 16 Apr 2023 22:56:22 +0000
Message-ID: <201027.rc1168046611@nixpkgs.nixlore.dev>
In-Reply-To: <201027.rc1168009107@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.rc1168009107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1168046611
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/fetch-dart-deps/default.nix b/pkgs/build-support/dart/fetch-dart-deps/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +          echo 1>&2 -e '\nThe pubspec.lock file is missing. This is a requirement for reproducible builds.' \
> +                       '\nThe following steps should be taken to fix this issue:' \
> +                       '\n  1. If you are building an application, contact the developer(s).' \
> +                       '\n     The pubspec.lock file should be provided with the source code.' \
> +                       '\n     https://dart.dev/guides/libraries/private-files#pubspeclock' \
> +                       '\n  2. An attempt to generate and print a compressed pubspec.lock file will be made now.' \
> +                       '\n     It is compressed with gzip and base64 encoded.' \
> +                       '\n     Paste it to a file and extract it with `base64 -d pubspec.lock.in | gzip -d > pubspec.lock`.' \

See: https://github.com/NixOS/nixpkgs/pull/201027/commits/075f50f2d167affaefe3783dc21922a8288f4247
