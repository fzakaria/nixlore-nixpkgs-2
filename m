From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Mon, 30 Oct 2023 19:12:23 +0000
Message-ID: <243023.rc1376695973@nixpkgs.nixlore.dev>
In-Reply-To: <243023.patch.ca28f8aa2952@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev> <243023.patch.ca28f8aa2952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#discussion_r1376695973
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

```suggestion
    } // optionalAttrs (postBuild != null) {
```
