From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: init at 0.3.3
Date: Sat, 14 Oct 2023 10:16:56 +0000
Message-ID: <261006.rc1359294006@nixpkgs.nixlore.dev>
In-Reply-To: <261006.patch.a26baa1954d3@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev> <261006.patch.a26baa1954d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006#discussion_r1359294006
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/use_system_vencord.patch b/pkgs/by-name/ve/vesktop/use_system_vencord.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/main/constants.ts
> ++++ b/src/main/constants.ts
> +@@ -16,7 +16,7 @@ export const VENCORD_THEMES_DIR = join(DATA_DIR, "themes");
> + // needs to be inline require because of circular dependency
> + // as otherwise "DATA_DIR" (which is used by ./settings) will be uninitialised
> + export const VENCORD_FILES_DIR =
> +-    (require("./settings") as typeof import("./settings")).Settings.store.vencordDir || join(DATA_DIR, "vencordDist");
> ++    (require("./settings") as typeof import("./settings")).Settings.store.vencordDir || "@VENCORD_STORE_DIR@";

```suggestion
+    (require("./settings") as typeof import("./settings")).Settings.store.vencordDir || "@vencord@";
```
