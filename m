From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: add darwin support
Date: Tue, 12 Sep 2023 18:43:29 +0000
Message-ID: <254788.rc1323427620@nixpkgs.nixlore.dev>
In-Reply-To: <254788.patch.495afc107139@nixpkgs.nixlore.dev>
References: <254788@nixpkgs.nixlore.dev> <254788.patch.495afc107139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254788#discussion_r1323427620
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -1,51 +1,109 @@
> [...]
> +    };
> +    x86_64-linux = fetchurl {
> +      url = "${base}/v${version}-beta/freetube_${version}_amd64.AppImage";
> +      sha256 = x86_64-linux-sha256;
> +    };
> +    aarch64-darwin = fetchurl {
> +      url = "${base}/v${version}-beta/freetube-${version}-mac-x64.dmg";
> +      sha256 = aarch64-darwin-sha256;

Isn't this the same as the `src` for `x86_64-darwin`? Does the extracted `asar` even differ between Linux and Mac? I'd suspect so because Electron is supposed to be platform-agnostic.
