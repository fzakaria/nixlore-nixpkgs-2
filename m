From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Thu, 05 Oct 2023 18:01:13 +0000
Message-ID: <257473.rc1347796686@nixpkgs.nixlore.dev>
In-Reply-To: <257473.patch.9e2ee4c84610@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.patch.9e2ee4c84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1347796686
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/default.nix b/pkgs/development/interpreters/babashka/default.nix
> @@ -6,94 +6,109 @@
> [...]
> +      "--native-image-info"
> +      "--enable-preview"
>      ];
> +
> +    doInstallCheck = true;
> +
> +    installCheckPhase = ''
> +      $out/bin/bb --version | grep '${version}'

```suggestion
    installCheckPhase = ''
      export CLJ_CONFIG="$TMP/.clojure"
      $out/bin/bb --version | grep '${version}'
```

That should fix the darwin issue
