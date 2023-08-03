From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{jax,jaxlib}: update to 0.4.14
Date: Thu, 03 Aug 2023 01:30:16 +0000
Message-ID: <246712.rc1282549943@nixpkgs.nixlore.dev>
In-Reply-To: <246712.patch.f4d63170eeb5@nixpkgs.nixlore.dev>
References: <246712@nixpkgs.nixlore.dev> <246712.patch.f4d63170eeb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246712#discussion_r1282549943
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -247,11 +259,12 @@ let
> [...]
> -        else
> -          "sha256-gLMJfJSQIdGGY2Ivx4IgDWg0hc+mxzlqY11CUkSWcjI=";
> +      sha256 = (if cudaSupport then {
> +        x86_64-linux = "sha256-8QaXoZq6oITRsYn4RdLUXcKQv3PJ4Q3ItX9PkBwxGBI=";
> +      } else {
> +        x86_64-linux = "sha256-M/h5EZmyiV4QvzgKRjdz7V1LHENUJlc/ig1QAItnWVQ=";
> +        aarch64-linux = "sha256-edkYcdlvOLNGRSanch1fGCZwq8SFn3TzcUNt1LhzG/E=";
> +      }).${stdenv.system} or (throw "jaxlib: unsupported system: ${stdenv.system}");

@uri-canva previously went through the trouble to avoid this kerfuffle in https://github.com/NixOS/nixpkgs/pull/221390. why does that break now? can we adjust the fetchAttrs such that the hashes match?
