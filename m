From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: Fix gratuitous rebuilds
Date: Tue, 27 Dec 2022 15:05:25 +0000
Message-ID: <207902.rc1057732213@nixpkgs.nixlore.dev>
In-Reply-To: <207902.rc1057422644@nixpkgs.nixlore.dev>
References: <207902@nixpkgs.nixlore.dev> <207902.rc1057422644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207902#discussion_r1057732213
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -93,7 +93,12 @@ in
>          };
>        });
>  
> -  system.stateVersion = "22.05";
> +  system = {
> +    # To prevent gratuitous rebuilds on each change to Nixpkgs
> +    nixos.revision = null;

According to `nix-diff`, the only thing that this option affects is the output of the `nixos-version --json` command.  If you set it to `null` then the output is:

```json
{"nixosVersion":"23.05pre-git"}
```

… whereas if you were to set it to a dummy revision then the output would be:

```json
{"nixosVersion":"23.05pre-git","nixpkgsRevision":"0000000000000000000000000000000000000000"}
```

I personally feel that setting it to `null` is the cleaner solution rather than generating a sentinel value that is invalid
