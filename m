From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] arduino-language-server: init at 0.7.1
Date: Fri, 02 Sep 2022 09:09:55 +0000
Message-ID: <189368.rc961465757@nixpkgs.nixlore.dev>
In-Reply-To: <189368@nixpkgs.nixlore.dev>
References: <189368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189368#discussion_r961465757
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-language-server/default.nix b/pkgs/development/embedded/arduino/arduino-language-server/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "arduino-language-server";
> +  version = "0.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "arduino";
> +    repo = pname;

While widely used, `repo` and `pname` semantically are not equal. For example, we can change `pname` of derivation with `overrideAttrs`, but in such case `repo` will be invalid.
