From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Wed, 12 May 2021 03:16:41 +0000
Message-ID: <122374.rc630695967@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc630642473@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc630642473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r630695967
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    MIX_ENV = mixEnv;
> +    MIX_DEBUG = if enableDebugInfo then 1 else 0;
> +    HEX_OFFLINE = 1;
> +
> +    setupHook = attrs.setupHook or
> +      writeText "setupHook.sh" ''
> +      addToSearchPath ERL_LIBS "$1/lib/erlang/lib"

I had added a debug line to see which dependencies where being imported
```
SETUP HOOK FOR /nix/store/37il3svijbcj67k2lfzz9hmwc9wdnqsl-ssl_verify_fun-1.1.6
SETUP HOOK FOR /nix/store/0w9i4f9rd39ap41six42rf6xdqv8ryaa-jason-1.2.2
SETUP HOOK FOR /nix/store/plcb89d9mkxnil0fgfaj5cncia7209ss-decimal-2.0.0
SETUP HOOK FOR /nix/store/37il3svijbcj67k2lfzz9hmwc9wdnqsl-ssl_verify_fun-1.1.6
SETUP HOOK FOR /nix/store/37il3svijbcj67k2lfzz9hmwc9wdnqsl-ssl_verify_fun-1.1.6
SETUP HOOK FOR /nix/store/0w9i4f9rd39ap41six42rf6xdqv8ryaa-jason-1.2.2
SETUP HOOK FOR /nix/store/plcb89d9mkxnil0fgfaj5cncia7209ss-decimal-2.0.0
SETUP HOOK FOR /nix/store/pq4zbzymfjssgfw961ihlwc185ibnn81-uri_query-0.1.2
SETUP HOOK FOR /nix/store/37il3svijbcj67k2lfzz9hmwc9wdnqsl-ssl_verify_fun-1.1.6
SETUP HOOK FOR /nix/store/0w9i4f9rd39ap41six42rf6xdqv8ryaa-jason-1.2.2
SETUP HOOK FOR /nix/store/plcb89d9mkxnil0fgfaj5cncia7209ss-decimal-2.0.0
SETUP HOOK FOR /nix/store/dm1jas9bacbd69l8k8x2xdwzv5yivzl1-plug-1.11.1
SETUP HOOK FOR /nix/store/pqhc5dp2l0rvcwgzdxx0qwkppg5whsj4-mime-1.6.0
SETUP HOOK FOR /nix/store/njlns3zbl9wr9kvmgsc8x7jvywz04hak-plug_crypto-1.2.2
SETUP HOOK FOR /nix/store/1kgn5nzp0g2q94f3jknd4h864fnl3cas-plug_cowboy-2.5.0
```
As I was seeing stuff appear twice in there i assumed the ERL_LIBS were being duplicated.
echoing the ERL_LIBS confirmed it wasn't. The logs are just stuff running on different cores. My bad.
