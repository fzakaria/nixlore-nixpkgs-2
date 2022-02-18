From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-cash: update and fix build
Date: Fri, 18 Feb 2022 12:22:08 +0000
Message-ID: <160607.rc809950558@nixpkgs.nixlore.dev>
In-Reply-To: <160607.patch.8d0aa028e166@nixpkgs.nixlore.dev>
References: <160607@nixpkgs.nixlore.dev> <160607.patch.8d0aa028e166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160607#discussion_r809950558
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
> @@ -3,15 +3,23 @@
> [...]
> -    sha256 = "sha256-ALIrNnhpX46xdQdfJdx/9e/QtdyBEgi5xLrbuOBJR7o=";
> +    sha256 = "sha256-/5b9V1m7hBI6qsLr1/nE9bWj2SPX9SmdlzzFqS3Nc6Q=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "relax-qdarkstyle-version-bound.patch";
> +      url = "https://github.com/Electron-Cash/Electron-Cash/pull/2396.patch";

Please don't use the PR diff URL. They are not deterministic and may cause build failure later. Use commit diff URL instead:
- `https://github.com/Electron-Cash/Electron-Cash/commit/086c7f797f60e9f7c84bc622d867c98cb3b743ee.patch`
- `https://github.com/Electron-Cash/Electron-Cash/commit/8d0aa028e1665196e6c8643eae1fbf9fae33e9f4.patch`

Also, let's add a comment for the PR URL before `fetchpatch`.
