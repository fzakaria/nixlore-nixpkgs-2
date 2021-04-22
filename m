From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-chglog: 0.9.1 -> 0.14.2
Date: Thu, 22 Apr 2021 00:21:38 +0000
Message-ID: <120097.rc617978441@nixpkgs.nixlore.dev>
In-Reply-To: <120097.patch.36775f7b653a@nixpkgs.nixlore.dev>
References: <120097@nixpkgs.nixlore.dev> <120097.patch.36775f7b653a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120097#discussion_r617978441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix b/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix
> @@ -1,18 +1,27 @@
> [...]
> +    sha256 = "124bqywkj37gv61fswgrg528bf3rjqms1664x22lkn0sqh22zyv1";
>    };
>  
> +  vendorSha256 = "09zjypmcc3ra7sw81q1pbbrlpxxp4k00p1cfkrrih8wvb25z89h5";
> +
> +  buildPhase = ''
> +    VERSION=${version} make build
> +  '';

```suggestion
  buildFlagsArray = [ "-ldflags= -s -w -X=main.Version=${version}" ];
```
