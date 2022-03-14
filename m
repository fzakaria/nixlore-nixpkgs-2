From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Mon, 14 Mar 2022 16:45:40 +0000
Message-ID: <164105.rc826166208@nixpkgs.nixlore.dev>
In-Reply-To: <164105.patch.44564fc39c8a@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev> <164105.patch.44564fc39c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#discussion_r826166208
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -60,16 +63,20 @@ in
> [...]
>      rev = version;
> -    sha256 = "sha256-1qx06MlEUjSS067FdQG1Bdi4ZAh3hPcNjUX5PIiC3Sk=";
> +    sha256 = "7Vuj4Gyd+dLUoCkR4SPkfGPwVQPRo2pHk0pRAsmtjxc=";
>    };
>  
>    patches = [
> +    (fetchpatch {
> +      url = "https://github.com/ibus/ibus/pull/2388/commits/33b4b3932bfea476a841f8df99e20049b83f4b0e.patch";

This URL might disappear, https://github.com/ibus/ibus/commit/33b4b3932bfea476a841f8df99e20049b83f4b0e.patch should be more stable.

Also please add a comment like `Fixes systemd unit installation path https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection` before the `fetchpatch` line.
