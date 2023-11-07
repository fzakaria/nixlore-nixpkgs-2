From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 10:39:13 +0000
Message-ID: <160346.rc1384717881@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc1384546002@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc1384546002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1384717881
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -0,0 +1,37 @@
> [...]
> +## buildCustomComponent
> +
> +Custom components should be packaged using the `buildCustomComponent`
> +function, that is provided by `home-assistant`. It builds upon
> +`buildPythonPackage` but uses a custom install and check phase.
> +
> +Python runtime dependencies that the component requires go into
> +`propagatedBuildInputs`.

Tested like this the result now propagates aio-geojson-client.

```patch
diff --git a/pkgs/servers/home-assistant/custom-components/prometheus-sensor/default.nix b/pkgs/servers/home-assistant/custom-components/prometheus-sensor/default.nix
index 94194b5ec8a4..0c2d223826ac 100644
--- a/pkgs/servers/home-assistant/custom-components/prometheus-sensor/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/prometheus-sensor/default.nix
@@ -1,6 +1,7 @@
 { lib
 , fetchFromGitHub
 , home-assistant
+, aio-geojson-client
 }:
 
 home-assistant.buildCustomComponent rec {
@@ -16,6 +17,10 @@ home-assistant.buildCustomComponent rec {
 
   dontBuild = true;
 
+  propagatedBuildInputs = [
+    aio-geojson-client
+  ];
+
   meta = with lib; {
     changelog = "https://github.com/mweinelt/ha-prometheus-sensor/blob/${version}/CHANGELOG.md";
     description = "Import prometheus query results into Home Assistant";
```

```
$ cat result/nix-support/propagated-build-inputs
/nix/store/z5781bknkpj7j1rmyh29c0yzqqp9cjbx-python3.11-aio-geojson-client-0.18 /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5 %      
```
