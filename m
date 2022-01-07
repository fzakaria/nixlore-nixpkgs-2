From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.10.0 -> 0.15.0
Date: Fri, 07 Jan 2022 16:29:16 +0000
Message-ID: <153821.rc780377945@nixpkgs.nixlore.dev>
In-Reply-To: <153821.rc780374075@nixpkgs.nixlore.dev>
References: <153821@nixpkgs.nixlore.dev> <153821.rc780374075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153821#discussion_r780377945
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -68,8 +68,12 @@ rustPlatform.buildRustPackage rec {
>      "--skip test_client"
>      "--skip test_client_errors"
>      "--skip test_client_all_subjects"
> +    "--skip test_client_subject_and_references"
>      "--skip test_no_block"
>      "--skip test_safe_mode"
> +    # this test is broken on 0.15.0
> +    # TODO: re-add it in a subsequent release

disclaimer: I'm working for materialize.

This is already fixed in a pending PR. Despite the test's name this doesn't actually test anything to do with threading, it tests whether the executable can parse the command line parameter for specifying the number of threads correctly, and passing a non-UTF8 value produces a different error than what the test expects.

tl;dr: this test can be safely ignored without user impact and will be fixed in the next release
