From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord-vencord: init at 4.1.1
Date: Sun, 16 Apr 2023 14:43:25 +0000
Message-ID: <226343.rc1167957529@nixpkgs.nixlore.dev>
In-Reply-To: <226343.patch.75d51afa426c@nixpkgs.nixlore.dev>
References: <226343@nixpkgs.nixlore.dev> <226343.patch.75d51afa426c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226343#discussion_r1167957529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +      ];
> +    meta = with lib;
> +      old.meta
> +      // {
> +        license = licenses.gpl3Only;
> +        maintainers = with maintainers; [FlafyDev NotAShelf];
> +      };
> +  })

```suggestion
}:
let
  vencord = callPackage ./vencord.nix {};
in
  webcord.overrideAttrs ({ patches ? [ ], ... }: {
    patches = patches ++ [
      (substituteAll {
         src = ./add-extension.patch;
         inherit vencord;
      })
    ];

    meta = old.meta // (with lib; {
      license = licenses.gpl3Only;
      maintainers = with maintainers; [FlafyDev NotAShelf];
    });
  })
```
