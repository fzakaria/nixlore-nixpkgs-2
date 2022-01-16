From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Sun, 16 Jan 2022 22:49:27 +0000
Message-ID: <138386.rc785529460@nixpkgs.nixlore.dev>
In-Reply-To: <138386.patch.756f45306b69@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev> <138386.patch.756f45306b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#discussion_r785529460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -126,14 +161,22 @@ let
>      '';
>    };
>  
> +  binPath = lib.strings.makeBinPath (
> +    [ acl gnugrep procps ]
> +    ++
> +    lib.lists.optional enableGui jdk8
> +  );

```suggestion
  binPath = lib.makeBinPath ([ acl gnugrep procps ]
    ++ lib.optional enableGui jdk8);
```
Please use lib.makeBinPath instead of lib.strings.makeBinPath.
