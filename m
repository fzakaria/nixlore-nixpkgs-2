From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gourou: init at 0.7.2
Date: Fri, 01 Jul 2022 05:56:11 +0000
Message-ID: <179678.rc911636579@nixpkgs.nixlore.dev>
In-Reply-To: <179678.rc911600755@nixpkgs.nixlore.dev>
References: <179678@nixpkgs.nixlore.dev> <179678.rc911600755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179678#discussion_r911636579
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/updfparser/default.nix b/pkgs/development/libraries/updfparser/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "updfparser";
> +  version = "unstable-2022-03-16";
> +
> +  src = fetchgit {
> +      url = "git://soutade.fr/updfparser";
> +      rev = "9d56c1d0b1ce81aae4c8db9d99a8b5d1f7967bcf";
> +      sha256 = "sha256-9dvibKiUbbI4CrmuAaJzlpntT0XdLvdGeC2/WzjlA5U=";

I fixed the indentation, but regarding the hashes, it's a bit more complicated than that:

```console
$ nix hash to-sri --type sha256 \
  `nix-prefetch-git git://soutade.fr/updfparser \
    9d56c1d0b1ce81aae4c8db9d99a8b5d1f7967bcf \
    2> /dev/null | jq -r .sha256`
sha256-9dvibKiUbbI4CrmuAaJzlpntT0XdLvdGeC2/WzjlA5U=
```

I am clueless why the CI got different values.
