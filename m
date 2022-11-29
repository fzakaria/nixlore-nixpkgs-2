From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Tue, 29 Nov 2022 18:55:28 +0000
Message-ID: <202526.rc1035160721@nixpkgs.nixlore.dev>
In-Reply-To: <202526.rc1035145618@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev> <202526.rc1035145618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#discussion_r1035160721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -16,6 +16,10 @@ rec {
>        autoModules = true;
>        target = "bzImage";
>      };
> +    gcc = {
> +      # this should match the microarchitecture level of lib.systems.architectures.features.default
> +      arch = "x86_64-v2";

Nice, this is now by default set. I still think we should backport a different commit to add ``gcc-x86_64-v1`` and ``gcc-x86_64-v1`` system features to older releases to make remote builds easier possible.
