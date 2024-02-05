From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Mon, 05 Feb 2024 14:52:22 +0000
Message-ID: <251706.rc1478377835@nixpkgs.nixlore.dev>
In-Reply-To: <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev> <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#discussion_r1478377835
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
> @@ -0,0 +1,234 @@
> [...]
> +  buildInputs = [ qtbase ];
> +
> +  preBuild = ''
> +    cd mozc/src
> +  '';
> +
> +  LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
> +  LC_ALL = "en_US.UTF-8";

```suggestion
  env.LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
  env.LC_ALL = "en_US.UTF-8";
```
Shall also add a comment on why they are set.
