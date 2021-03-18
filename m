From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Thu, 18 Mar 2021 20:59:33 +0000
Message-ID: <116758.rc597238409@nixpkgs.nixlore.dev>
In-Reply-To: <116758.patch.739df9658847@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev> <116758.patch.739df9658847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#discussion_r597238409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,67 +1,106 @@
> [...]
> -
> -  version = "9.2.16.0";
> +  # The version number here is whatever is reported by the RUBY_VERSION string
> +  rubyVersion = callPackage ../ruby/ruby-version.nix { } "2" "5" "7" "";
> +  jruby-src = fetchFromGitHub {
> +    owner = "jruby";
> +    repo = "jruby";
> +    rev = "${jrubyVersion}";

```suggestion
    rev = jrubyVersion;
```
