From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sun, 21 Jan 2024 13:52:07 +0000
Message-ID: <256946.rc1460893452@nixpkgs.nixlore.dev>
In-Reply-To: <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1460893452
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  env.NIX_LDFLAGS = "-ludev";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D {execution,actiontools,tools}/*.so -t $out/lib
> +    install -D actions/actionpack*.so -t $out/lib/actions
> +    install -D actiona actexec -t $out/bin

```suggestion
    install -Dm755 actiona actexec -t $out/bin
```
