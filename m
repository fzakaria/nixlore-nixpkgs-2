From: "wheelsandmetal" <wheelsandmetal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-plus-plus: init at 1.3.3
Date: Thu, 24 Mar 2022 10:25:26 +0000
Message-ID: <162641.c1077470432@nixpkgs.nixlore.dev>
In-Reply-To: <162641@nixpkgs.nixlore.dev>
References: <162641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162641#issuecomment-1077470432
X-GitHub-Login: wheelsandmetal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews both! (please bare with me, pretty inexperienced with nix :grimacing: ) 

> There is a static variant of the library being built: you may want to move that to a `dev` output or disable it.

Regarding this I wasn't sure what the standard way to support static pkgs is, redis-plus-plus has cmake flags `-DREDIS_PLUS_PLUS_BUILD_STATIC=OFF` and `-DREDIS_PLUS_PLUS_BUILD_SHARED=OFF` which can be used to toggle which is built. Should I do what boost does and allow overriding to specify which to build

i.e
```nix
        (redis-plus-plus.override { enableShared = false; enableStatic = true; })
```

I know there is static packages overlay, but I'm not sure exactly what the `dev` output is
