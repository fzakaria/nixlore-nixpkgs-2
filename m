From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newcomputermodern: init at 4.4
Date: Tue, 26 Dec 2023 09:33:21 +0000
Message-ID: <223417.c1869405940@nixpkgs.nixlore.dev>
In-Reply-To: <223417@nixpkgs.nixlore.dev>
References: <223417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223417#issuecomment-1869405940
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also like for this to be a separate package, especially for use with typst.

Typst has `newcomputermodern` embedded by default in it.

> @drupol it would be fine to just repackage this from texlive, as per @apfelkuchen6 suggestion, you was too eager to delete the branch :)
> This is slightly more convenient that it being a list, and would adhere to the output directory structure.
> After all some other fonts are packaged two times too, like libertine that typst uses.

I just tried to use the following without success:
```nix
  fonts.packages = [
    pkgs.texlive.newcomputermodern.pkgs
  ];
```
Error:
```
       … while calling 'check'

         at /nix/store/55ql4j8d47xjvfa8xggjddgfwny4n9j7-source/lib/types.nix:510:15:

          509|       descriptionClass = "noun";
          510|       check = x: isStringLike x && builtins.substring 0 1 (toString x) == "/";
             |               ^
          511|       merge = mergeEqualOption;

       … while evaluating derivation 'fontconfig-conf'
         whose name attribute is located at /nix/store/55ql4j8d47xjvfa8xggjddgfwny4n9j7-source/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'buildCommand' of derivation 'fontconfig-conf'

         at /nix/store/55ql4j8d47xjvfa8xggjddgfwny4n9j7-source/pkgs/build-support/trivial-builders/default.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       … while evaluating derivation 'fc-00-nixos-cache.conf'
         whose name attribute is located at /nix/store/55ql4j8d47xjvfa8xggjddgfwny4n9j7-source/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'text' of derivation 'fc-00-nixos-cache.conf'

         at /nix/store/55ql4j8d47xjvfa8xggjddgfwny4n9j7-source/pkgs/build-support/trivial-builders/default.nix:148:16:

          147|     runCommand name
          148|       { inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                ^
          149|         passAsFile = [ "text" ];

       … while calling anonymous lambda

         at /nix/store/55ql4j8d47xjvfa8xggjddgfwny4n9j7-source/nixos/modules/config/fonts/fontconfig.nix:54:39:

           53|         <!-- Font directories -->
           54|         ${concatStringsSep "\n" (map (font: "<dir>${font}</dir>") config.fonts.packages)}
             |                                       ^
           55|         ${optionalString (pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) ''

       … while calling anonymous lambda

         at /nix/store/55ql4j8d47xjvfa8xggjddgfwny4n9j7-source/lib/types.nix:528:14:

          527|       merge = loc: defs:
          528|         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
             |              ^
          529|           imap1 (m: def':

       error: A definition for option `fonts.packages."[definition 1-entry 6]"' is not of type `path'. Definition values:
       - In `/nix/store/2rk77kqp7x6y33gcy9mxwhrvnklggf6b-source/hosts/common/fonts.nix':
           [
             <derivation texlive-newcomputermodern-4.4>
             <derivation texlive-newcomputermodern.doc-4.4>
           ]
```
Do you think we should repackage this as a regular derivation?
