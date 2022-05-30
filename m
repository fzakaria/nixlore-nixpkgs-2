From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Mon, 30 May 2022 20:30:39 +0000
Message-ID: <173702.rc885067345@nixpkgs.nixlore.dev>
In-Reply-To: <173702.patch.032f261fae00@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev> <173702.patch.032f261fae00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#discussion_r885067345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
> @@ -17,7 +17,19 @@ buildGoModule rec {
> [...]
>  
> -  checkFlags = [ "-short" ];
> +  # Disable tests as they require various workarounds for Linux
> +  # and Darwin.
> +  #
> +  # Linux & Darwin:
> +  # - Wants `.git` in source dir to test building a release (TestBuild)
> +  # - Tries to mutate $XDG_CONFIG_HOME on Linux and $HOME on Darwin (various)

Can we disable this one test and do
```
preCheck = ''
  export XDG_CONFIG_HOME=$(mktemp -d)
'';
```
?

Darwin can stay disabled.
