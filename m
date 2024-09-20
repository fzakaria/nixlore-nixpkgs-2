From: "jaymehta-g" <jaymehta-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sublime4 failed to build , caused by openssl_1_1 being marked insecure
Date: Fri, 20 Sep 2024 15:37:19 +0000
Message-ID: <239615.c2364008085@nixpkgs.nixlore.dev>
In-Reply-To: <239615@nixpkgs.nixlore.dev>
References: <239615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239615#issuecomment-2364008085
X-GitHub-Login: jaymehta-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even after adding the allow insecure openssl snippet like the error tells me to, I get the exact same error as if the snippet isn't there

I create, import, and enable the module:
```
{pkgs, lib, config, ...}:
{
    options = {
        sublime-text.enable =
            lib.mkEnableOption "enables";
    };

    config = lib.mkIf config.sublime-text.enable {
        environment.systemPackages = with pkgs; [
            sublime4
        ];
        nixpkgs.config.permittedInsecurePackages = [
            "openssl-1.1.1w"
        ];
    };
}
```
and get

 big ahh error
error:
       … while calling the 'head' builtin

         at /nix/store/qkzr5clkyq7j6n43qs5ff73in6c3wacv-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/qkzr5clkyq7j6n43qs5ff73in6c3wacv-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘openssl-1.1.1w’ in /nix/store/qkzr5clkyq7j6n43qs5ff73in6c3wacv-source/pkgs/development/libraries/openssl/default.nix:233 is marked as insecure, refusing to evaluate.

       Known issues:
        - OpenSSL 1.1 is reaching its end of life on 2023/09/11 and cannot be supported through the NixOS 23.11 release cycle. https://www.openssl.org/blog/blog/2023/03/28/1.1.1-EOL/

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘openssl-1.1.1w’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "openssl-1.1.1w"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘openssl-1.1.1w’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "openssl-1.1.1w"
              ];
            }
