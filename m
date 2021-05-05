From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goss: init at 0.3.16
Date: Wed, 05 May 2021 09:01:38 +0000
Message-ID: <121497.rc626394899@nixpkgs.nixlore.dev>
In-Reply-To: <121497.patch.cad7a9793d9a@nixpkgs.nixlore.dev>
References: <121497@nixpkgs.nixlore.dev> <121497.patch.cad7a9793d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121497#discussion_r626394899
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "goss";
> +    rev = "v${version}";
> +    sha256 = "1m5w5vwmc9knvaihk61848rlq7qgdyylzpcwi64z84rkw8qdnj6p";
> +  };
> +
> +  vendorSha256 = "1lyqjkwj8hybj5swyrv6357hs8sxmf4wim0c8yhfb9mv7fsxhrv7";
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X=main.version=${version}" ];

```suggestion
  preBuild = ''
    buildFlagsArray+=("-ldflags" "-s -w -X main.version=v${version}")
  '';
```

It's arguably better to set `buildFlagsArray` through bash currently, but it's not a big deal, especially for just setting ldflags.
Go packaging docs also don't reflect this suggestion atm.
More details here:
https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md
