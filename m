From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Mon, 30 Oct 2023 19:12:49 +0000
Message-ID: <243023.rc1376696337@nixpkgs.nixlore.dev>
In-Reply-To: <243023.rc1376695973@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev> <243023.rc1376695973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#discussion_r1376696337
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -380,6 +383,8 @@ rec {
>            runHook postCheck
>          ''
>          else checkPhase;
> +    } // optionalAttrs (postBuild == null) {

tests.writeTextFile on x86_64-linux Skipped — [No attempt](https://github.com/NixOS/nixpkgs/pull/243023/checks?check_run_id=18100314083)

Apparently this test is not getting run as part of CI?
