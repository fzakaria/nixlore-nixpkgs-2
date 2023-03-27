From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmpreaper: init at 1.6.17
Date: Mon, 27 Mar 2023 22:28:08 +0000
Message-ID: <223440.rc1149847657@nixpkgs.nixlore.dev>
In-Reply-To: <223440.patch.0980b86854dd@nixpkgs.nixlore.dev>
References: <223440@nixpkgs.nixlore.dev> <223440.patch.0980b86854dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223440#discussion_r1149847657
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "1.6.17";
> +  src = fetchurl {
> +    url = "https://deb.debian.org/debian/pool/main/t/tmpreaper/tmpreaper_${version}.tar.gz";
> +    sha256 = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";
> +  };
> +
> +  meta = {
> +    platforms = [ "x86_64-darwin" "aarch64-darwin" ];

this should use `lib.platforms.darwin` instead of a list of strings, though `lib.platforms.unix` is probably more correct (it being taken from debian)
