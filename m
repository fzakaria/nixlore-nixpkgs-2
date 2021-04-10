From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence2: init at 2.2.1
Date: Sat, 10 Apr 2021 19:39:39 +0000
Message-ID: <119063.rc611085070@nixpkgs.nixlore.dev>
In-Reply-To: <119063.patch.368ef57d3112@nixpkgs.nixlore.dev>
References: <119063@nixpkgs.nixlore.dev> <119063.patch.368ef57d3112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119063#discussion_r611085070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence2/default.nix b/pkgs/tools/networking/telepresence2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0y7np7i7isj0ydli3n33hcw8id24zvnkn4ghih917r2wd74r44f4";
> +  };
> +
> +  vendorSha256 = "0s2fyb77zkr97dknsay7sz9xhm59wmga89dipcg7d17v0q5inz9m";
> +
> +  buildFlagsArray = ''
> +    -ldflags=-X=github.com/telepresenceio/telepresence/v2/pkg/version.Version=${src.rev}

```suggestion
    -ldflags=-s -w -X=github.com/telepresenceio/telepresence/v2/pkg/version.Version=${src.rev}
```
