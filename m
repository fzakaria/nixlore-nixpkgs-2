From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Thu, 16 Nov 2023 13:24:47 +0000
Message-ID: <256324.rc1395690681@nixpkgs.nixlore.dev>
In-Reply-To: <256324.rc1394874590@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.rc1394874590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1395690681
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/flags.nix b/pkgs/development/cuda-modules/flags.nix
> @@ -0,0 +1,318 @@
> [...]
> +      hostIsAarch64 = hostPlatform.isAarch64;
> +    in
> +      trivial.throwIfNot
> +      (anyJetsons -> (allJetsons && hostIsAarch64))
> +      ''
> +        Jetson devices cannot be targeted with non-Jetson devices. Additionally, they require hostPlatform to be aarch64.
> +        You requested ${builtins.toJSON cudaCapabilities} for host platform ${hostPlatform.system}.
> +        Exactly one of the following must be true:

Good catch, I indeed still need to use `ALLOW_UNSUPPORTED_PLATFORMS` (or another flags, I don't remember, I set many :sweat_smile: ) and `--impure` to build anything from this PR on the Jetson
