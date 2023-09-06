From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Wed, 06 Sep 2023 16:03:29 +0000
Message-ID: <251706.rc1317516975@nixpkgs.nixlore.dev>
In-Reply-To: <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev> <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#discussion_r1317516975
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +      aarch64-linux = "sha256-B2KpzgOaUoojtg8SHZUH4Hjkrw8wSdCFmZqTtEK28eY=";
> +    }.${stdenv.system};
> +  };
> +
> +  buildAttrs = {
> +    postPatch = ''
> +      sed -ri -e "s|^(LINUX_MOZC_SERVER_DIR = ).+|\1\"$out/lib/mozc\"|" mozc/src/config.bzl
> +

```suggestion
      sed -ri -e "s|^(EMACS_MOZC_HELPER_DIR = ).+|\1\"$out/bin\"|" mozc/src/config.bzl

```
Fix the install path for `mozc_emacs_helper`.
