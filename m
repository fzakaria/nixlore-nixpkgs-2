From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Fri, 06 Oct 2023 22:44:03 +0000
Message-ID: <257473.rc1349374467@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1347796686@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1347796686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1349374467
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

yep, sorry for not explaining the reason.  

In the test phase we invoke `bb clojure --version`, which mimics Clojure CLI.  Clojure determines the path to the Clojure user configuration (e.g.: `~/.clojure`), and checks for a `deps.edn` file on that location. If there isn't any, it copies the default `deps.edn` file there. On Linux, in the Nix build sandbox, the path is `/build/.clojure/deps.edn`, which is writable. But on MacOS is `/var/empty/.clojure/deps.edn`, and the process fails because it can't write there. 

We can set `CLJ_CONFIG` to use a different path, so the process can copy the `deps.edn` file.

I wrote a gist with a deeper explanation:
https://gist.github.com/jlesquembre/ad7cb8357fe13312eb23a437b87bcd2b
