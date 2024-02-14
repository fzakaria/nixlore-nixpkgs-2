From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Wed, 14 Feb 2024 21:20:44 +0000
Message-ID: <251706.rc1490082318@nixpkgs.nixlore.dev>
In-Reply-To: <251706.rc1478381317@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev> <251706.rc1478381317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#discussion_r1490082318
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
> @@ -0,0 +1,234 @@
> [...]
> +          "url = \"file://$PWD/jp-zip-codes/jigyosyo.zip\""
> +    '';
> +
> +    preInstall = ''
> +      rm -rf $bazelOut/external/qt_linux
> +    '';
> +
> +    sha256 = "sha256-TNeU39pmUXBn0NC5Zwu9p4I86LhT432whrhM63UPQ7U=";

The hash is now platform-independent because `qt_linux` is no longer vendored by bazel. The CI should error out otherwise, because of the `aarch64-linux` builder.
