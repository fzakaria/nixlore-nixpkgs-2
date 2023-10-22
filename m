From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Sun, 22 Oct 2023 17:46:20 +0000
Message-ID: <259068.rc1367944140@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1357277736@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1357277736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1367944140
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -307,6 +308,7 @@ in buildPythonPackage rec {
>        cuda_nvrtc.lib
>        cuda_nvtx.dev
>        cuda_nvtx.lib # -llibNVToolsExt
> +      cudatoolkit

> why including cudatoolkit is that problematic ?

Because `cudatoolkit` is populated from the `.runfile`, which isn't in any way marked as redistributable, and which brings all of cuda components (including the gui tools) in one (two) output(s), and which we don't properly maintain, and which increases the runtime closure by some 10-15GiB of stuff we don't ever use, and changes the `outputPath`s way more frequently because of how many dependencies affect it
