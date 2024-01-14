From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Sun, 14 Jan 2024 10:35:50 +0000
Message-ID: <246923.c1890912798@nixpkgs.nixlore.dev>
In-Reply-To: <246923@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#issuecomment-1890912798
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 4f3e29f3a3d6f1a115b23ba8fd5dd560b825d6d8 `nixos/mandoc: use MANPATH environment variable` broke evaluation of `nixosTests.documentation` test:

```
$ nix build -f. nixosTests.documentation
error:
       … while calling the 'derivationStrict' builtin

         at /derivation-internal.nix:9:12:

            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'documentation-check'
         whose name attribute is located at /home/slyfox/dev/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:352:7

       … while evaluating attribute 'optionsJSON' of derivation 'documentation-check'

         at /home/slyfox/dev/git/nixpkgs-master/nixos/modules/misc/documentation/test.nix:42:43:

           41| {
           42|   inherit (sys.config.system.build.manual) optionsJSON;
             |                                           ^
           43| } ''

       error: The option `environment.profileRelativeSessionVariables' does not exist. Definition values:
       - In `/home/slyfox/dev/git/nixpkgs-master/nixos/modules/misc/mandoc.nix':
           {
             _type = "if";
             condition = false;
             content = {
               MANPATH = [
           ...
```
