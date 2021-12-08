From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] promscale: 0.6.2 -> 0.7.1
Date: Wed, 08 Dec 2021 13:00:30 +0000
Message-ID: <149609.rc764843772@nixpkgs.nixlore.dev>
In-Reply-To: <149609.patch.1f8a8bd75abe@nixpkgs.nixlore.dev>
References: <149609@nixpkgs.nixlore.dev> <149609.patch.1f8a8bd75abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149609#discussion_r764843772
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/promscale/default.nix b/pkgs/servers/monitoring/prometheus/promscale/default.nix
> @@ -29,6 +29,10 @@ buildGoModule rec {
>      fi
>    '';

Would be nice to also remove `doInstallCheck` and `installCheckPhase` and move to `testVersion` in this update:
```diff
 { lib
 , buildGoModule
 , fetchFromGitHub
+, promscale
+, testVersion
 }:

-  doInstallCheck = true;
-  installCheckPhase = ''
-    if [[ "$("$out/bin/${pname}" -version)" == "${version}" ]]; then
-      echo '${pname} smoke check passed'
-    else
-      echo '${pname} smoke check failed'
-      exit 1
-    fi
-  '';

+  passthru.tests.version = {
+    package = promscale;
+    command = "promscale -version";
+  };

```
