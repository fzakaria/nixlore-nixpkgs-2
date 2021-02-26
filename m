From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridge, yabridgectl: 3.0.0 -> 3.0.1
Date: Fri, 26 Feb 2021 19:35:41 +0000
Message-ID: <114476.rc583872326@nixpkgs.nixlore.dev>
In-Reply-To: <114476.rc583871097@nixpkgs.nixlore.dev>
References: <114476@nixpkgs.nixlore.dev> <114476.rc583871097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114476#discussion_r583872326
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -51,19 +51,19 @@ let
>        repo = "vst3sdk";
>        rev = version;
>        fetchSubmodules = true;
> -      sha256 = "1fqpylkbljifwdw2z75agc0yxnhmv4b09fxs3rvlw1qmm5mwx0p2";
> +      sha256 = "sha256-4oLOa6kVB053Hrq7BBbZFdruAXuqnC944y5Kuib1F7s=";

When `fetchSubmodules` is set under `fetchFromGitHub`, it uses `fetchgit` instead of `fetchzip`, but that currently doesn't support the `hash` attribute yet: https://github.com/NixOS/nixpkgs/pull/79987
```
error: anonymous function at /home/kira/Dev/external/nixpkgs/master/pkgs/build-support/fetchgit/default.nix:15:1 called with unexpected argument 'hash', at /home/kira/Dev/external/nixpkgs/master/pkgs/build-support/fetchgithub/default.nix:41:1
```
