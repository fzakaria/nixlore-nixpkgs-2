From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] promscale: 0.10.0 -> 0.17.0
Date: Tue, 11 Apr 2023 18:52:08 +0000
Message-ID: <220812.r1379887381@nixpkgs.nixlore.dev>
In-Reply-To: <220812@nixpkgs.nixlore.dev>
References: <220812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220812#pullrequestreview-1379887381
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but remember to remove unsupported software from nixpkgs.
A warning should also be thrown, might be implemented with `lib.warn`:

```diff
diff --git a/pkgs/servers/monitoring/prometheus/promscale/default.nix b/pkgs/servers/monitoring/prometheus/promscale/default.nix
index 7dcc5f01e47..cfdb1756128 100644
--- a/pkgs/servers/monitoring/prometheus/promscale/default.nix
+++ b/pkgs/servers/monitoring/prometheus/promscale/default.nix
@@ -52,5 +52,6 @@ buildGoModule rec {
     license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = with maintainers; [ _0x4A6F anpin ];
+    broken = lib.warn "promscale is deprecated and will be removed in a future release, see https://github.com/timescale/promscale/issues/1836" false;
   };
 }
```

Reviewed-by: 0x4A6F <0x4A6F@users.noreply.github.com>
