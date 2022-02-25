From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Fri, 25 Feb 2022 04:18:25 +0000
Message-ID: <158613.rc814463480@nixpkgs.nixlore.dev>
In-Reply-To: <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev> <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#discussion_r814463480
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -51,46 +69,54 @@ let
>            computers, each of which may be prone to failures.
>          '';
>          maintainers = with maintainers; [ volth illustris ];
> -        platforms = [ "x86_64-linux" ];
> +        platforms = builtins.attrNames sha256;

```suggestion
        platforms = attrNames sha256;
```

since there is a `with lib` at the start, using `lib.attrNames` is simpler.
