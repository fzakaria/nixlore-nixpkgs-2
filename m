From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] graylog: init at 4.0.8, 4.3.9, 5.0.2
Date: Tue, 08 Nov 2022 12:37:37 +0000
Message-ID: <197524.rc1016579828@nixpkgs.nixlore.dev>
In-Reply-To: <197524.patch.efbcbc56117c@nixpkgs.nixlore.dev>
References: <197524@nixpkgs.nixlore.dev> <197524.patch.efbcbc56117c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197524#discussion_r1016579828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7380,7 +7380,14 @@ with pkgs;
> [...]
> -  graylog = callPackage ../tools/misc/graylog { };
> +  graylog =  hiPrio graylog-3_3;
> +
> +  graylog-3_3 = callPackage ../tools/misc/graylog/v3.3.nix { };
> +
> +  graylog-4_0 = callPackage ../tools/misc/graylog/v4.0.nix { };
> +
> +  graylog-4_3 = callPackage ../tools/misc/graylog/v4.3.nix { };

```suggestion
  graylog-3_3 = callPackage ../tools/misc/graylog/3.3.nix { };

  graylog-4_0 = callPackage ../tools/misc/graylog/4.0.nix { };

  graylog-4_3 = callPackage ../tools/misc/graylog/4.3.nix { };
```
