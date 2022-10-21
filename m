From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-server: init at 1.4.0
Date: Fri, 21 Oct 2022 21:35:46 +0000
Message-ID: <196937.rc1002201730@nixpkgs.nixlore.dev>
In-Reply-To: <196937.patch.35da064ed574@nixpkgs.nixlore.dev>
References: <196937@nixpkgs.nixlore.dev> <196937.patch.35da064ed574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196937#discussion_r1002201730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sonic-server/default.nix b/pkgs/servers/search/sonic-server/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-ObhKGjaIma6fUVUT3xadpy/GPYlnm0nKmRVxFmoePyQ=";
> +
> +  buildNoDefaultFeatures = true;
> +  buildFeatures =
> +    (lib.optional withJemallocAllocator "allocator-jemalloc")
> +    ++ (lib.optional withChineseTokenizer "tokenizer-chinese");

```suggestion
  buildFeatures = lib.optional withJemallocAllocator "allocator-jemalloc"
    ++ lib.optional withChineseTokenizer "tokenizer-chinese";
```
