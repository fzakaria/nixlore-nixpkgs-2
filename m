From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: refactor jruby to allow multiple versions
Date: Fri, 07 Aug 2020 16:29:53 +0000
Message-ID: <94876.rc467145065@nixpkgs.nixlore.dev>
In-Reply-To: <94876.patch.1846317dc9c0@nixpkgs.nixlore.dev>
References: <94876@nixpkgs.nixlore.dev> <94876.patch.1846317dc9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94876#discussion_r467145065
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,63 +1,26 @@
> [...]
> -  passthru = oldAttrs.passthru // {
> -    devEnv = callPackage ../ruby/dev.nix {
> -      ruby = jruby;
> -    };
> +  v9_2_13_0 = generic_jruby {
> +    version = "9.2.13.0";
> +    sha256 = "0n5glz6xm3skrfihzn3g5awdxpjsqn2k8k46gv449rk2l50w5a3k";
> +    rubyVersion = rubyVersion "2" "5" "7" "";

```bash
❯ nix run -f $(pwd) jruby-group.v9_2_12_0 --command ruby -e 'puts RUBY_VERSION'
[1 built, 25 copied (211.7 MiB), 67.4 MiB DL]
2.5.7
```
