From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] removeReferencesTo: kill lone hashes
Date: Thu, 25 Aug 2022 22:49:40 +0000
Message-ID: <188299.c1227832109@nixpkgs.nixlore.dev>
In-Reply-To: <188299@nixpkgs.nixlore.dev>
References: <188299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188299#issuecomment-1227832109
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not too hard to check:
```nix
stdenv.mkDerivation {
  name = "foo";
  dontUnpack = true;
  installPhase = ''
    hello=${builtins.unsafeDiscardStringContext hello}
    hello=''${hello#/nix/store/}
    hello=''${hello%%-*}
    echo "$hello" > "$out"
  '';
  disallowedReferences = [ hello ];
}
```
```
$ nix-build foo.nix
[...]
error: output '/nix/store/7zg67r2a7jggh7qqnl538sxhslmwjszj-foo' is not allowed to refer to the following paths:
         /nix/store/yspx4mzdrhsr37yy1yzd00vgv47wkizc-hello-2.12
$ cat /nix/store/7zg67r2a7jggh7qqnl538sxhslmwjszj-foo
yspx4mzdrhsr37yy1yzd00vgv47wkizc
```
