From: "ldub" <ldub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writeArgbashShellApplication
Date: Fri, 07 Jul 2023 06:38:14 +0000
Message-ID: <223144.c1624829769@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144#issuecomment-1624829769
X-GitHub-Login: ldub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would something more like this work?
```nix
writeArgbashShellApplication =
  { name
  , text
  , runtimeInputs ? [ ]
  , checkPhase ? null
  }:
  stdenv.mkDerivation {
    inherit name;
    buildInputs = [ argbash ] ++ runtimeInputs;
    builder = writeText "builder.sh" ''
      source $stdenv/setup

      cat >template.m4 <<EOF
      ${text}
      EOF

      argbash -o $out template.m4

      ${optionalString (checkPhase != null) checkPhase}
    '';
  };
```
its a shame that i cant use writeShellApplication and get the shellcheck functionality and other stuff for free
