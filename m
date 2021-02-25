From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 25 Feb 2021 12:27:36 +0000
Message-ID: <112477.rc582792886@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r582792886
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -1,8 +1,16 @@
> [...]
> -stdenvNoCC.mkDerivation ({
> +{ name
> +, version
> +, sha256
> +, src
> +, mixEnv ? "prod"
> +, debug ? false
> +, buildEnvVars ? { }

I think the same thing as I said here https://github.com/NixOS/nixpkgs/pull/112477#discussion_r582781269 can apply here, we could do like other fetchers (e.g. [GitHub](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgithub/default.nix#L11) and [GitLab](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgitlab/default.nix#L22)) and allow overriding everything that way. I'm not sure why in their case, they place it after, though.
