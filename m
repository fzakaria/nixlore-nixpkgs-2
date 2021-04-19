From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 19 Apr 2021 12:24:32 +0000
Message-ID: <119719.rc615800721@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615800721
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, vala, cmake }:
> +
> +let
> +  libevhtp = import ./libevhtp.nix {
> +    inherit stdenv lib fetchFromGitHub cmake libevent;
> +  };
> +  oniguruma = import ./oniguruma.nix { inherit stdenv lib fetchFromGitHub cmake; };
> +in stdenv.mkDerivation rec {

I'm getting errors when trying some of these programs out:

```
~/nixpkgs ((792b8f64…))> /nix/store/kmhchjnd2ixm8n7bq23p6map8550qwig-seafile-server-8.0.4/bin/seafile-admin --help                                                                                                                                         
  File "/nix/store/kmhchjnd2ixm8n7bq23p6map8550qwig-seafile-server-8.0.4/bin/seafile-admin", line 12
    print 'Python 3 not supported yet. Quit now'
          ^
SyntaxError: Missing parentheses in call to 'print'. Did you mean print('Python 3 not supported yet. Quit now')?
```

And this one says nothing:
```
~/nixpkgs ((792b8f64…))> /nix/store/kmhchjnd2ixm8n7bq23p6map8550qwig-seafile-server-8.0.4/bin/seaf-server --help
```
