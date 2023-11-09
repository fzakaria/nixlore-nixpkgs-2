From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Thu, 09 Nov 2023 13:51:43 +0000
Message-ID: <160346.rc1388032113@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc1387406218@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc1387406218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1388032113
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/build-custom-component/default.nix b/pkgs/servers/home-assistant/build-custom-component/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +with home-assistant.python.pkgs; let
> +  manifestRequirementsCheckHook = import ./manifest-requirements-check-hook.nix {
> +    inherit makeSetupHook;
> +    inherit (home-assistant) python;
> +  };
> +in buildPythonPackage ({
> +  inherit pname version format src;

Patching seems to work fine for me.

```diff
diff --git a/pkgs/servers/home-assistant/custom-components/prometheus-sensor/default.nix b/pkgs/servers/home-assistant/custom-components/prometheus-sensor/default.nix
index 07bcd9abec1c..298828ca825e 100644
--- a/pkgs/servers/home-assistant/custom-components/prometheus-sensor/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/prometheus-sensor/default.nix
@@ -14,6 +14,10 @@ buildHomeAssistantComponent rec {
     hash = "sha256-10COLFXvmpm8ONLyx5c0yiQdtuP0SC2NKq/ZYHro9II=";
   };
 
+  patches = [
+    ./test.patch
+  ];
+
   dontBuild = true;
 
   meta = with lib; {
```

leads to

```
prometheus-sensor> patching sources
prometheus-sensor> applying patch /nix/store/fvh4hp8iglcr1hlf6qqixb6s21n1sn5p-test.patch
prometheus-sensor> patching file test.md
```
