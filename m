From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sregex: init at 0.0.1
Date: Wed, 28 Jun 2023 08:02:48 +0000
Message-ID: <240100.rc1244841576@nixpkgs.nixlore.dev>
In-Reply-To: <240100.patch.202e90dccd88@nixpkgs.nixlore.dev>
References: <240100@nixpkgs.nixlore.dev> <240100.patch.202e90dccd88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240100#discussion_r1244841576
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sregex/default.nix b/pkgs/development/libraries/sregex/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "openresty";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-HZ9O/3BQHHrTVLLlU0o1fLHxyRSesBhreT3IdGHnNsg=";
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" "CC=${stdenv.cc}/bin/cc" ];

```suggestion
  makeFlags = [ "PREFIX=$(out)" "CC:=$(CC)" ];
```
As "${stdenv.cc}/bin/cc" is not always correct, for example cross compilers are prefixed with the target platform.
