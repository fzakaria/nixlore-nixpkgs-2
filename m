From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writeShellScript rejects valid scripts that use extglob
Date: Sun, 13 Jun 2021 14:19:50 +0000
Message-ID: <126344.c860218673@nixpkgs.nixlore.dev>
In-Reply-To: <126344@nixpkgs.nixlore.dev>
References: <126344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126344#issuecomment-860218673
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to finish this, this snippet proves override should work, note that I'm not a bash expert, but this seems to do the right thing:
```nix
with import <nixpkgs> {};
let
  wto = makeOverridable writeTextFile;
  # copied from trivial-builders.nix except for swapping out writeTextFile for wto
  writeShellScript = name: text:
    wto {
      inherit name;
      executable = true;
      text = ''
        #!${runtimeShell}
        ${text}
        '';
      checkPhase = ''
        ${stdenv.shell} -n $out
      '';
    };
in
  (writeShellScript "foo" ''
    shopt -s extglob
    echo @(foo|bar)
    '').override (old: builtins.trace old {
      checkPhase = ''
        export BASHOPTS
        shopt -s extglob
        ${old.checkPhase}     
        #shopt -u extglob\n
        '';
      })
```
Sample output:
```
$ nix-build wat.nix 
trace: { checkPhase = <CODE>; executable = true; name = "foo"; text = <CODE>; }
these derivations will be built:
  /nix/store/rmiz6jiagxd0hd46lfylklh0zn9g6aqw-foo.drv
building '/nix/store/rmiz6jiagxd0hd46lfylklh0zn9g6aqw-foo.drv'...
/nix/store/7nb7m06k4s3dbpzbvb1402va02gi25mq-foo
```
If you PR something like this I think it maybe shouldn't even cause a mass-rebuild?
