From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tortoisehg: Add qt5.qtwayland support
Date: Wed, 27 Sep 2023 14:02:59 +0000
Message-ID: <256326.rc1338665942@nixpkgs.nixlore.dev>
In-Reply-To: <256326.rc1335046774@nixpkgs.nixlore.dev>
References: <256326@nixpkgs.nixlore.dev> <256326.rc1335046774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256326#discussion_r1338665942
X-GitHub-Login: doronbehar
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

> Is there a reason for removing this test? You've basically reverted my change to a previous state, that was found to be not sufficient in a case of mercurial version mismatch - #156146 .

Thanks for commenting @gbtb . Indeed this information was missing, I didn't know about the behavior you described in #156146. I now readded a simpler version of what was there before, with a comment, so that people like me in the future won't be tempted to do the same as I did. For next time, comments are better then commit messages, precisely for these kind of situations!
