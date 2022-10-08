From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4v: 2021.3.2186916 -> 2022.2.2336701, fix ELF patching, add macOS support
Date: Sat, 08 Oct 2022 00:23:16 +0000
Message-ID: <190073.rc990560504@nixpkgs.nixlore.dev>
In-Reply-To: <190073.patch.a289e7feb19e@nixpkgs.nixlore.dev>
References: <190073@nixpkgs.nixlore.dev> <190073.patch.a289e7feb19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190073#discussion_r990560504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4v/default.nix b/pkgs/applications/version-management/p4v/default.nix
> @@ -1,84 +1,40 @@
> [...]
> +      url = "https://web.archive.org/web/20220902181457/https://ftp.perforce.com/perforce/r22.2/bin.linux26x86_64/p4v.tgz";
> +      sha256 = "8fdade4aafe25f568a61cfd80823aa90599c2a404b7c6b4a0862c84b07a9f8d2";
> +    };
> +    "x86_64-darwin" = fetchurl {
> +      url = "https://web.archive.org/web/20220902194716/https://ftp.perforce.com/perforce/r22.2/bin.macosx1015x86_64/P4V.dmg";
> +      sha256 = "c4a9460c0f849be193c68496c500f8a785c740f5bea5b5e7f617969c20be3cd7";
> +    };
>    };

```suggestion
  } or (throw "Unuspported system: ${stdenv.hostPlatform.system}");
```
