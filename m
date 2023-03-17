From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 15:13:56 +0000
Message-ID: <221229.rc1140365234@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1140109682@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1140109682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1140365234
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -46,14 +47,14 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    checkPhase = ''
> -    # Exclude tests that require sqlite's sqldiff command, since
> -    # it isn't yet packaged for NixOS, although 2 PRs exist:
> -    # - https://github.com/NixOS/nixpkgs/pull/69112
> -    # - https://github.com/NixOS/nixpkgs/pull/75784
> -    # Once this is merged, these tests can be run as well.
> +    # skip these tests, our files are too young:
> +    # tests/test_web_media.py::SyncAppFunctionalMediaTest::test_sync_mediaChanges ValueError: ZIP does not support timestamps before 1980

Just setting that wasn't enough, the test still has the same error.

I'm pretty inclined to not spend any more time on this since I'm hoping to delete that package pretty soon anyway (in favor of the rust sync server)
