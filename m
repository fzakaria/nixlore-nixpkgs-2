From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run the result of writeScriptBin when using fish shell.
Date: Mon, 03 Aug 2020 08:19:20 +0000
Message-ID: <94577.c667881625@nixpkgs.nixlore.dev>
In-Reply-To: <94577@nixpkgs.nixlore.dev>
References: <94577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94577#issuecomment-667881625
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem isn't related related to `fish`, `writeScriptBin` expects the scripts *content*, not a path as second argument:

``` nix
with import ./. {};
writeScriptBin "foo" ''
  #! ${runtimeShell} -e
  echo hello
''
```

In your case you probably want to do sth like this:

``` nix
with import ./. {};
writeScriptBin "foo" (builtins.readFile ./hello.sh)
```
