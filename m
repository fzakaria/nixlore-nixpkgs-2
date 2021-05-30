From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 30 May 2021 15:48:01 +0000
Message-ID: <119110.c851020204@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-851020204
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated default options:
```diff
diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 48be8aec654..a11c9238784 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -69,13 +69,13 @@ in {

     listenWeb = lib.mkOption {
       type = lib.types.int;
-      default = 443;
+      default = 9000;
       description = "listen port for WEB server.";
     };

     enableWebHttps = lib.mkOption {
       type = lib.types.bool;
-      default = true;
+      default = false;
       description = "Enable or disable HTTPS protocol.";
     };

```
Required for correct working without nginx service and https protocol.

> I think this prevents you from accidentially overriding settings e.g if you set both `services.peertube.settings.listen.port` and `services.peertube.listenHttp` but set them to different values one of the values is silently lost.

If the values are different, then the system will generate an error:
```
error: The option `services.peertube.settings.webserver.port' has conflicting definition values:
- In `.../nixops/deploy/labs/vm11-tech/others/peertube.nix': 443
- In `.../src-nix/nixpkgs/nixos/modules/services/web-apps/peertube.nix': 80
(use '--show-trace' to show detailed location information)

```

In the current variant, it will be easier for the user to find the parameters necessary for work in `nixos-option services.peertube`
