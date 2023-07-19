From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Wed, 19 Jul 2023 15:18:03 +0000
Message-ID: <243520.rc1268231153@nixpkgs.nixlore.dev>
In-Reply-To: <243520.patch.7f61b01600ec@nixpkgs.nixlore.dev>
References: <243520@nixpkgs.nixlore.dev> <243520.patch.7f61b01600ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520#discussion_r1268231153
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -180,18 +180,18 @@ rec {
> [...]
> -       findFirst (x: x > 3) 7 [ 1 6 4 ]
> -       => 6
> -       findFirst (x: x > 9) 7 [ 1 6 4 ]
> -       => 7
> +       findFirstIndex (x: x > 3) null [ 1 6 4 ]
> +       => 1
> +       findFirstIndex (x: x > 9) null [ 1 6 4 ]
> +       => null

```suggestion
       findFirstIndex (x: x > 3) null [ 0 6 4 ]
       => 1
       findFirstIndex (x: x > 9) null [ 0 6 4 ]
       => null
```

Make 1 unambiguous.
