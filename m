From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: https://search.nixos.org/options show strange example for httpd .listen ? (json? python?)
Date: Sat, 09 Oct 2021 12:58:12 +0000
Message-ID: <140822.c939293153@nixpkgs.nixlore.dev>
In-Reply-To: <140822@nixpkgs.nixlore.dev>
References: <140822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140822#issuecomment-939293153
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier I think this may be right up your alley to check all of these in Nixpkgs.

You could prepend `p: with p; ` to the expressions to make Nix's scope checking ineffective.
```console
$ nix-instantiate --eval --expr 'x: with x; pkgs.runCommand "foo" {}'
<LAMBDA>

$ nix-instantiate --eval --expr 'x: with x; {"I am": "JSON"}'
error: syntax error, unexpected ':', expecting '.' or '='

       at «string»:1:19:

            1| x: with x; {"I am": "JSON"}
             |                   ^


```
You could probably run that in a derivation as well because it doesn't need the store.
