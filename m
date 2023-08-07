From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Mon, 07 Aug 2023 12:09:58 +0000
Message-ID: <246923.rc1285778707@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1285778707
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -36,28 +38,166 @@ in {
> [...]
> +              '';
> +            };
> +            fragment = lib.mkEnableOption (lib.mdDoc ''
> +              Omit the <!DOCTYPE> declaration and the <html>, <head>, and <body>
> +              elements and only emit the subtree below the <body> element in HTML
> +              output of {manpage}`mandoc(1)`. The style argument will be ignored.
> +              This is useful when embedding manual content within existing documents.
> +            '');

 I think the documentation would look awkward with `mkEnableOption`, so we should override it:
```suggestion
            output.fragment = lib.mkEnableOption null // {
              description = lib.mdDoc ''
                Whether to omit the <!DOCTYPE> declaration and the <html>, <head>, and <body>
                elements and only emit the subtree below the <body> element in HTML
                output of {manpage}`mandoc(1)`. The style argument will be ignored.
                This is useful when embedding manual content within existing documents.
              ''
            };
```
