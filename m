From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildRustPackage: factor out cargoCheckHook and cargoInstallHook
Date: Tue, 16 Feb 2021 07:13:39 +0000
Message-ID: <113193.rc576593082@nixpkgs.nixlore.dev>
In-Reply-To: <113193.rc576572802@nixpkgs.nixlore.dev>
References: <113193@nixpkgs.nixlore.dev> <113193.rc576572802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113193#discussion_r576593082
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -196,7 +196,7 @@ sometimes it may be necessary to disable this so the tests run consecutively.
>  ```nix
>  rustPlatform.buildRustPackage {
>    /* ... */
> -  cargoParallelTestThreads = false;
> +  dontUseCargoParallelTests = true;

I agree. There was another API change (removal of the `target` argument of `buildRustPackage`). I can do a PR for the release notes after this one that summarizes all the changes.
