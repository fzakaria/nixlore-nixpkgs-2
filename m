From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mov-cli: unstable-2022-06-30 -> 1.3.8
Date: Mon, 22 May 2023 02:00:32 +0000
Message-ID: <229837.rc1199880702@nixpkgs.nixlore.dev>
In-Reply-To: <229837.patch.0a652e0139c0@nixpkgs.nixlore.dev>
References: <229837@nixpkgs.nixlore.dev> <229837.patch.0a652e0139c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229837#discussion_r1199880702
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mov-cli/default.nix b/pkgs/applications/video/mov-cli/default.nix
> @@ -1,29 +1,54 @@
> [...]
> +    format = "pyproject";
> +    src = fetchFromGitHub {
> +      owner = "mov-cli";
> +      repo = "mov-cli";
> +      rev = "6d05915c4ce152344ed2a364adfd225e592c8a01";
> +      sha256 = "sha256-Eo1Izb++lTjksjMPmV1dA2mee7I4lVdKBBIBcxXZreE=";
> +    };
> +    propagatedBuildInputs = [

We should use `python3Packages` instead of explicitly specifying `python310Packages`.
