From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Thu, 21 Sep 2023 01:54:46 +0000
Message-ID: <253428.rc1332353789@nixpkgs.nixlore.dev>
In-Reply-To: <253428.patch.20a9a21b246c@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev> <253428.patch.20a9a21b246c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#discussion_r1332353789
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
> @@ -224,7 +238,9 @@ let
>          contain duplicate names
>          (note that setting names are case insensitive).
>        '';
> -    }) cfg.servers);
> +    }) cfg.servers)
> +    # XXX migration code for freeform settings, this can be removed after 23.11:
> +    ++ (enrichMigrationInfos "assertions" (addText: { assertion, message }: { inherit assertion; message = addText message; }));

This line took me a few minutes to figure out. I finally realized that it's equivalent to this:

```nix
   ++ (enrichMigrationInfos "assertions" (addText: assertion: assertion // { message = addText assertion.message; }));
```

I think your style here is fine - just commenting in case others are similarly confused!
