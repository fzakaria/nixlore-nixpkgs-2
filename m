From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tortoisehg: Add qt5.qtwayland support
Date: Sat, 23 Sep 2023 17:32:46 +0000
Message-ID: <256326.rc1335046774@nixpkgs.nixlore.dev>
In-Reply-To: <256326.patch.2b7716202018@nixpkgs.nixlore.dev>
References: <256326@nixpkgs.nixlore.dev> <256326.patch.2b7716202018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256326#discussion_r1335046774
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/tortoisehg/default.nix b/pkgs/applications/version-management/tortoisehg/default.nix
> @@ -14,40 +14,44 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  # In python3Packages.buildPythonApplication doCheck is always true, and we
> +  # override it to not run the default unittests
>    checkPhase = ''
> -    export QT_QPA_PLATFORM=offscreen
> -    echo "test: thg smoke test"
> -    $out/bin/thg -h > help.txt &
> -    sleep 1s
> -    if grep "list of commands" help.txt; then

Is there a reason for removing this test? You've basically reverted my change to a previous state, that was found to be not sufficient in a case of mercurial version mismatch - https://github.com/NixOS/nixpkgs/pull/156146 .
