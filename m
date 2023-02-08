From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Wed, 08 Feb 2023 10:01:20 +0000
Message-ID: <208866.rc1099909018@nixpkgs.nixlore.dev>
In-Reply-To: <208866.patch.17de7db78367@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev> <208866.patch.17de7db78367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#discussion_r1099909018
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/workbench/default.nix b/pkgs/development/tools/workbench/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    libadwaita
> +    librest_1_0
> +    libsecret
> +    libsoup_3
> +  ];
> +
> +  doCheck = true;
> +

```suggestion
  preFixup = ''
    # https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-341793501
    sed -e '2iimports.package._findEffectiveEntryPointName = () => "re.sonny.Workbench"' \
      -i $out/bin/re.sonny.Workbench
    gappsWrapperArgs+=(--prefix PATH : $out/bin)
  '';
```
