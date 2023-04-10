From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Mon, 10 Apr 2023 18:56:50 +0000
Message-ID: <225503.rc1161989889@nixpkgs.nixlore.dev>
In-Reply-To: <225503.patch.9822bbfc3395@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.patch.9822bbfc3395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1161989889
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -39,6 +50,147 @@ let
> [...]
> +        postFixup = ''
> +          ln -t "$out"/bin -s '${bin.metapost}/bin/'{r-upmpost,updvitomp,upmpost}
> +        '';
> +      };
> +
> +      # xindy is broken on some platforms unfortunately
> +      xindy = if (bin ? xindy)
> +        then orig.xindy

```suggestion
        then orig.xindy // {
          # we don't have xindy.run (we use the regular clisp somewhere in the nix store instead)
          # and xindy.mem is in lib/ (where it arguably belongs)
          binfiles = lib.subtractLists [ "xindy.mem" "xindy.run" ] orig.xindy.binfiles;
        }
        else removeAttrs orig.xindy [ "binfiles" ];
```
