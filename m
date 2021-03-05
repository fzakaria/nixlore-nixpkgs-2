From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Fri, 05 Mar 2021 18:13:37 +0000
Message-ID: <115016.c791593197@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-791593197
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current progress is this:

```diff
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 1e5ea0f7532..b6260e238e6 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -132,6 +132,7 @@ in with py.pkgs; buildPythonApplication rec {
     asynctest
     pytest-aiohttp
     pytest-rerunfailures
+    pytest-timeout
     pytest-xdist
     pytestCheckHook
     requests-mock
@@ -287,6 +288,8 @@ in with py.pkgs; buildPythonApplication rec {
   ];
 
   pytestFlagsArray = [
+    "-vvv"
+    "--timeout 60"
     # limit amout of runners to reduce race conditions
     "-n auto"
     # retry racy tests that end in "RuntimeError: Event loop is closed"
@@ -304,6 +307,11 @@ in with py.pkgs; buildPythonApplication rec {
     "tests/components"
     # pyotp since v2.4.0 complains about the short mock keys, hass pins v2.3.0
     "tests/auth/mfa_modules/test_notify.py"
+  ] ++ lib.optionals (stdenv.isAarch64) [
+    # tests get stuck on aarch64
+    "tests/components/zha/test_discover.py"
+    "tests/components/zwave/test_init.py"
+    "tests/components/zwave/test_climate.py"
   ];
 
   disabledTests = [

```

Sadly the timeout never triggers, it just gets stuck at 99%. I wonder what it would take to get upstream to run their test suite on aarch64 as well, given that there are so many ARM SBCs out there running home-assistant, especially the https://www.home-assistant.io/blue/.
