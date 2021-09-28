From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Tue, 28 Sep 2021 10:21:31 +0000
Message-ID: <136909.rc717435596@nixpkgs.nixlore.dev>
In-Reply-To: <136909.rc717381355@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.rc717381355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r717435596
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -40,13 +40,13 @@ in {
>            executable = mkOption {
>              type = types.path;
>              description = "Executable to run sandboxed";
> -            example = literalExample "''${lib.getBin pkgs.firefox}/bin/firefox";
> +            example = literalExample ''"''${lib.getBin pkgs.firefox}/bin/firefox"'';

Perhaps a `"`-string is still easier to read in this case, because `''${` is kind of an awful escape sequence.
```suggestion
            example = literalExample "\"\${lib.getBin pkgs.firefox}/bin/firefox\"";
```
