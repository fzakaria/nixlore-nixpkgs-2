From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: refactor jruby to allow multiple versions
Date: Fri, 07 Aug 2020 16:29:44 +0000
Message-ID: <94876.rc467144983@nixpkgs.nixlore.dev>
In-Reply-To: <94876.patch.1846317dc9c0@nixpkgs.nixlore.dev>
References: <94876@nixpkgs.nixlore.dev> <94876.patch.1846317dc9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94876#discussion_r467144983
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,63 +1,26 @@
> [...]
> -  passthru = rec {
> -    rubyEngine = "jruby";
> -    gemPath = "lib/${rubyEngine}/gems/${rubyVersion.libDir}";
> -    libPath = "lib/${rubyEngine}/${rubyVersion.libDir}";
> +  v9_2_12_0 = generic_jruby {
> +    version = "9.2.12.0";
> +    sha256 = "013c1q1n525y9ghp369z1jayivm9bw8c1x0g5lz7479hqhj62zrh";
> +    rubyVersion = rubyVersion "2" "5" "7" "";

```bash
> nix run -f $(pwd) jruby-group.v9_2_13_0 --command ruby -e 'puts RUBY_VERSION'
2.5.7
```
