From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/4]_pidgin-with-plugins:_fix_evaluation_failure_in_use_?= =?utf-8?q?of_non-existent_'m=E2=80=A6?=
Date: Wed, 10 Nov 2021 08:03:49 +0000
Message-ID: <145321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145321
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…ajorVersion'

Currently attempt to evaluate `pidgin-with-plugins` with plugins fails as:

    $ nix build --impure --expr 'with import ./. {}; pidgin-with-plugins.override { plugins = [ pidgin-window-merge ]; }'
    error: attribute 'majorVersion' missing

       at pkgs/applications/networking/instant-messengers/pidgin/wrapper.nix:14:63:

           13|     wrapProgram $out/bin/pidgin \
           14|       --suffix-each PURPLE_PLUGIN_PATH ':' "$out/lib/purple-${pidgin.majorVersion} $out/lib/pidgin" \
             |                                                               ^
           15|       ${toString extraArgs}

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145321
base-commit: 738c4cf00c92f39bfbeb8e9699b3767a5a9c966c
