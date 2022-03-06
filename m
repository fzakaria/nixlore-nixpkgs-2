From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tox-node: fix config hash and url
Date: Sun, 06 Mar 2022 02:56:33 +0000
Message-ID: <162411.rc820172320@nixpkgs.nixlore.dev>
In-Reply-To: <162411.patch.d94be445264f@nixpkgs.nixlore.dev>
References: <162411@nixpkgs.nixlore.dev> <162411.patch.d94be445264f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162411#discussion_r820172320
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tox-node.nix b/nixos/modules/services/networking/tox-node.nix
> @@ -11,8 +11,8 @@ let
>      # fetchurl should be switched to getting this file from tox-node.src once
>      # the dpkg directory is in a release
>      src = pkgs.fetchurl {
> -      url = "https://raw.githubusercontent.com/tox-rs/tox-node/master/dpkg/config.yml";
> -      sha256 = "1431wzpzm786mcvyzk1rp7ar418n45dr75hdggxvlm7pkpam31xa";
> +      url = "https://raw.githubusercontent.com/tox-rs/tox-node/5d972d0b692e411e16fdfcc46ac40379660e716e/dpkg/config.yml";
> +      sha256 = "sha256-pUex0tYePy0P7tT5KceR3a1XdnVovDqWoFUsPeGaiw4=";

Maybe we can get the file from `tox-node.src`? See the comment above.

I haven't tested this, but it should be something like this, can you give it a try?

```nix
src = "${pkgs.tox-node.src}/dpkg/config.yml";
