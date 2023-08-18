From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 16.2.0 -> 16.2.1
Date: Fri, 18 Aug 2023 19:55:12 +0000
Message-ID: <249908.rc1298821170@nixpkgs.nixlore.dev>
In-Reply-To: <249908.patch.49b3bb7d5e32@nixpkgs.nixlore.dev>
References: <249908@nixpkgs.nixlore.dev> <249908.patch.49b3bb7d5e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249908#discussion_r1298821170
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
> @@ -17,18 +17,19 @@ buildGoModule rec {
> [...]
> -    sha256 = "sha256-gTjGf/WuMoGNvsiWWj3Y7l2MvSzBM12RY/Odolm4fNw=";
> +    sha256 = "sha256-GMvBZ3H29F4XyisAt3J4VWRwaEIF7ZQ/tI0gKbDTS/E=";
>    };
>  
>    patches = [
>      ./fix-shell-path.patch
>      ./remove-bash-test.patch
> +    ./fix-invalid-host-header.patch # see https://gitlab.com/gitlab-org/gitlab-runner/-/merge_requests/4249

It's preferred to use `fetchpatch` instead of commitint the patch to nixpkgs.

I think you should be able to use https://gitlab.com/gitlab-org/gitlab-runner/-/merge_requests/4249.patch as the url.

See https://github.com/NixOS/nixpkgs/blob/6039decbd1c40e31b25a71fefe23b007e9fc92d4/pkgs/development/libraries/librest/1.0.nix#L30 for an example.
