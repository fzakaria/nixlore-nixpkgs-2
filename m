From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jazz2: switch to finalAttrs, use runCommandLocal for content, migrate to by-name
Date: Thu, 23 Nov 2023 09:53:21 +0000
Message-ID: <259774.rc1403147745@nixpkgs.nixlore.dev>
In-Reply-To: <259774.patch.80aced8d5cb1@nixpkgs.nixlore.dev>
References: <259774@nixpkgs.nixlore.dev> <259774.patch.80aced8d5cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259774#discussion_r1403147745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jazz2/package.nix b/pkgs/by-name/ja/jazz2/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "jazz2";
> +  version = "2.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "deathkiller";
> +    repo = "jazz2-native";
> +    rev = finalAttrs.version;

FYI this is ineffective until the hash is overwritten
