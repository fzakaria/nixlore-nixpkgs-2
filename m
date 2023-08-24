From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bark: init at unstable-2023-08-22
Date: Thu, 24 Aug 2023 21:43:53 +0000
Message-ID: <251208.rc1304901022@nixpkgs.nixlore.dev>
In-Reply-To: <251208.patch.abefa4c7d307@nixpkgs.nixlore.dev>
References: <251208@nixpkgs.nixlore.dev> <251208.patch.abefa4c7d307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251208#discussion_r1304901022
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/bark/default.nix b/pkgs/tools/audio/bark/default.nix
> @@ -0,0 +1,29 @@
> +{ rustPlatform
> +, fetchFromGitHub
> +, lib
> +, pkg-config
> +, alsa-lib
> +, speexdsp
> +}:
> +rustPlatform.buildRustPackage {

```suggestion
{ lib
, rustPlatform
, fetchFromGitHub
, pkg-config
, alsa-lib
, speexdsp
}:

rustPlatform.buildRustPackage {
```

According to coding convention, lib should come first.

> Arguments should be listed in the order they are used, with the exception of lib, which always goes first.

See https://ryantm.github.io/nixpkgs/contributing/coding-conventions/
