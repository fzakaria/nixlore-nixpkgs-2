From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cataclysm-dda-git: 2021-07-03 -> 2022-08-20
Date: Fri, 19 Aug 2022 15:58:31 +0000
Message-ID: <187209.c1220835690@nixpkgs.nixlore.dev>
In-Reply-To: <187209@nixpkgs.nixlore.dev>
References: <187209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187209#issuecomment-1220835690
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this PR on `x86_64-darwin` with

```diff
diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 3c791cba3f5..6ad8b0a07e0 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -34,8 +34,6 @@ let
     meta = common.meta // {
       maintainers = with lib.maintainers;
       common.meta.maintainers ++ [ rardiol ];
-      # /nix/store/s8xaq3x7mcysvd752in2nihb1nr6svsl-SDL2-2.0.20-dev/include/SDL2/SDL_events.h:645:65: error: use of old-style cast [-Werror,-Wold-style-cast]
-      broken = (stdenv.isDarwin && stdenv.isx86_64);
     };
   });
 in
```

and confirmed that it builds successfully.
@SallyGordon Could you remove the above two lines?
