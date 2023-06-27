From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Tue, 27 Jun 2023 10:00:02 +0000
Message-ID: <226734.rc1243479923@nixpkgs.nixlore.dev>
In-Reply-To: <226734.rc1231988790@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.rc1231988790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1243479923
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -1,59 +1,108 @@
> [...]
> +  wil = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "wil";
> +    rev = "v1.0.230411.1";
> +    sha256 = "sha256-5DBJDgwZljfiCFMPlPE9aZ41rKnEVzLUcxRTgxqPWHw=";
> +  };
> +
> +  flatbuffers = fetchFromGitHub {

I tried to use the dependencies from nixpkgs where possible, but the remaining ones are often ancient and the nixpkgs versions don't work. Would it make things better if I were to use `overrideAttrs` for the dependencies where possible? My hope is that all of this gets better in the next release(s).
