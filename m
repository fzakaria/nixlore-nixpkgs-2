From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: 0.10.8 -> 0.10.9
Date: Tue, 04 Jul 2023 19:39:49 +0000
Message-ID: <239083.rc1252309295@nixpkgs.nixlore.dev>
In-Reply-To: <239083.rc1252306943@nixpkgs.nixlore.dev>
References: <239083@nixpkgs.nixlore.dev> <239083.rc1252306943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239083#discussion_r1252309295
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -139,30 +139,37 @@ stdenv.mkDerivation rec {
> [...]
> +      sedReplace="$(cat <<\EOF | sed -ze 's/\n/\\n/g'
> +      [[package]]
> +      name = "color-name"
> +      version = "\1"
> +      source = "git+https://github.com/lilyinstarlight/color-name#cac0ed5b7d2e0682c08c9bfd13089d5494e81b9a"
> +      EOF
> +      )"
> +      sed -i -ze "s|$sedSearch|$sedReplace|g" $out/Cargo.lock

It's on my todo list to get upstream on another crate, but unfortunately all of the crates I surveyed wouldn't quite have a one-to-one mapping with the color names in this crate. I'll probably just open an issue asking what they would prefer to do about it

I've also considered forking it and uploading my own crate to crates.io, but that would probably seem more suspicious to the gst-plugins-rs project and I was really hoping the original maintainer would just respond to https://github.com/annymosse/color-name/pull/2 and avoid these contingencies...
