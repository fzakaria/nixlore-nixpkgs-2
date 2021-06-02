From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aarch64 darwin eval
Date: Wed, 02 Jun 2021 02:48:22 +0000
Message-ID: <125184.rc643613473@nixpkgs.nixlore.dev>
In-Reply-To: <125184.r673738977@nixpkgs.nixlore.dev>
References: <125184@nixpkgs.nixlore.dev> <125184.r673738977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184#discussion_r643613473
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
> @@ -151,6 +151,7 @@
>    QuartzCore                       = { inherit ApplicationServices CoreImage CoreVideo Metal OpenCL libobjc; };
>    QuickLook                        = { inherit ApplicationServices; };
>    QuickLookThumbnailing            = {};
> +  QuickTime                        = { inherit ApplicationServices AudioUnit Carbon CoreAudio CoreServices OpenGL QuartzCore; };

This framework doesn't seem to exist, (`nix-build -A darwin.apple_sdk.frameworks.QuickTime` fails). I haven't found a canonical source, but it looks like this was removed around macOS 10.13.

We could add `{ QuickTime = null; }` in `apple_sdk.nix`'s framework setup, which I think will fix the evaluation.
