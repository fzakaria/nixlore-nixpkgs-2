From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aarch64 darwin eval
Date: Wed, 02 Jun 2021 14:48:39 +0000
Message-ID: <125184.rc644039846@nixpkgs.nixlore.dev>
In-Reply-To: <125184.rc643613473@nixpkgs.nixlore.dev>
References: <125184@nixpkgs.nixlore.dev> <125184.rc643613473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184#discussion_r644039846
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
> @@ -151,6 +151,7 @@
>    QuartzCore                       = { inherit ApplicationServices CoreImage CoreVideo Metal OpenCL libobjc; };
>    QuickLook                        = { inherit ApplicationServices; };
>    QuickLookThumbnailing            = {};
> +  QuickTime                        = { inherit ApplicationServices AudioUnit Carbon CoreAudio CoreServices OpenGL QuartzCore; };

`null` makes the evaluation fail, so I've added an empty set with a comment that it doesn't exist.
