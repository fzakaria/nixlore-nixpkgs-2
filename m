From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Wed, 03 Mar 2021 23:59:41 +0000
Message-ID: <115016.c790165642@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-790165642
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following, but it results in the tests not finding aiohttp_cors.

```patch
diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
index 1f2e13f3732..7d0a031be72 100644
--- a/nixos/modules/services/misc/home-assistant.nix
+++ b/nixos/modules/services/misc/home-assistant.nix
@@ -183,8 +183,14 @@ in {
     };
 
     package = mkOption {
-      default = pkgs.home-assistant;
-      defaultText = "pkgs.home-assistant";
+      default = pkgs.home-assistant.overridePythonAttrs (oldAttrs: {
+        doCheck = false;
+      });
+      defaultText = literalExample ''
+        pkgs.home-assistant.overridePythonAttrs (oldAttrs: {
+          doCheck = false;
+        }
+      '';
       type = types.package;
       example = literalExample ''
         pkgs.home-assistant.override {
```

```
hass # [    5.818279] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setup of domain logger took 0.0 seconds
hass # [    5.819942] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setting up http
hass # [    5.825566] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Error during setup of component http
hass # [    5.826350] hass[722]: Traceback (most recent call last):
hass # [    5.826836] hass[722]:   File "/nix/store/gvzp61ynjg1c9dr2jba4ja2swlbmm90l-homeassistant-2021.3.0/lib/python3.8/site-packages/homeassistant/setup.py", line 213, in _async_setup_component
hass # [    5.828039] hass[722]:     result = await task
hass # [    5.828470] hass[722]:   File "/nix/store/gvzp61ynjg1c9dr2jba4ja2swlbmm90l-homeassistant-2021.3.0/lib/python3.8/site-packages/homeassistant/components/http/__init__.py", line 210, in async_setup
hass # [    5.830821] hass[722]:     server = HomeAssistantHTTP(
hass # [    5.831271] hass[722]:   File "/nix/store/gvzp61ynjg1c9dr2jba4ja2swlbmm90l-homeassistant-2021.3.0/lib/python3.8/site-packages/homeassistant/components/http/__init__.py", line 316, in __init__
hass # [    5.832405] hass[722]:     setup_cors(app, cors_origins)
hass # [    5.833560] hass[722]:   File "/nix/store/gvzp61ynjg1c9dr2jba4ja2swlbmm90l-homeassistant-2021.3.0/lib/python3.8/site-packages/homeassistant/components/http/cors.py", line 26, in setup_cors
hass # [    5.834864] hass[722]:     import aiohttp_cors
hass # [    5.835553] hass[722]: ModuleNotFoundError: No module named 'aiohttp_cors'
hass # [    5.836764] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of system_log. Setup failed for dependencies: http
hass # [    5.838257] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for system_log: Could not set up all dependencies.
hass # [    5.839609] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.bootstrap] Setting up stage 1: {'image', 'lovelace', 'device_automation', 'auth', 'person', 'search', 'system_log', 'onboarding', 'frontend', 'websocket_api', 'api', 'config', 'http'}
hass # [    5.867062] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setting up lovelace
hass # [    5.874013] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setting up device_automation
hass # [    5.874873] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setup of domain device_automation took 0.0 seconds
hass # [    5.876540] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of image. Setup failed for dependencies: http
hass # [    5.877624] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for image: Could not set up all dependencies.
hass # [    5.878799] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of auth. Setup failed for dependencies: http
hass # [    5.879682] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for auth: Could not set up all dependencies.
hass # [    5.881515] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of websocket_api. Setup failed for dependencies: http
hass # [    5.883960] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for websocket_api: Could not set up all dependencies.
hass # [    5.885806] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of api. Setup failed for dependencies: http
hass # [    5.886679] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for api: Could not set up all dependencies.
hass # [    5.888477] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of config. Setup failed for dependencies: http
hass # [    5.890927] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for config: Could not set up all dependencies.
hass # [    5.892819] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of person. Setup failed for dependencies: image
hass # [    5.894459] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for person: Could not set up all dependencies.
hass # [    5.895397] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of search. Setup failed for dependencies: websocket_api
hass # [    5.896604] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for search: Could not set up all dependencies.
hass # [    5.897987] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setup of domain lovelace took 0.0 seconds
hass # [    5.899008] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of onboarding. Setup failed for dependencies: auth, http, person
hass # [    5.900292] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for onboarding: Could not set up all dependencies.
hass # [    5.901780] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of frontend. Setup failed for dependencies: api, auth, config, http, onboarding, search, system_log, websocket_api
hass # [    5.903498] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for frontend: Could not set up all dependencies.
hass # [    5.904973] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.bootstrap] Setting up stage 2: {'binary_sensor', 'mqtt'}
hass # [    5.957993] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setting up binary_sensor
hass # [    5.958908] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setup of domain binary_sensor took 0.0 seconds
hass # [    5.960115] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of mqtt. Setup failed for dependencies: http
hass # [    5.961802] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for mqtt: Could not set up all dependencies.
hass # [    5.963800] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of mqtt. Setup failed for dependencies: http
hass # [    5.964682] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to prepare setup for platform mqtt.binary_sensor: Could not set up all dependencies.
hass # [    5.966991] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.bootstrap] Home Assistant initialized in 0.20s
hass # [    5.967995] hass[722]: 2021-03-03 23:58:00 WARNING (MainThread) [homeassistant.bootstrap] Detected that frontend did not load. Activating safe mode
hass # [    5.970798] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.bootstrap] Starting in safe mode
hass # [    5.971548] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_0) [homeassistant.loader] Loaded homeassistant from homeassistant.components.homeassistant
hass # [    5.973184] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_1) [homeassistant.loader] Loaded persistent_notification from homeassistant.components.persistent_notification
hass # [    5.974796] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setting up homeassistant
hass # [    5.976160] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setup of domain homeassistant took 0.0 seconds
hass # [    5.978032] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setting up persistent_notification
hass # [    5.979673] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setup of domain persistent_notification took 0.0 seconds
hass # [    5.982186] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_1) [homeassistant.loader] Loaded http from homeassistant.components.http
hass # [    5.983808] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_0) [homeassistant.loader] Loaded safe_mode from homeassistant.components.safe_mode
hass # [    5.985548] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_3) [homeassistant.loader] Loaded frontend from homeassistant.components.frontend
hass # [    5.987764] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_1) [homeassistant.loader] Loaded api from homeassistant.components.api
hass # [    5.988971] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_2) [homeassistant.loader] Loaded auth from homeassistant.components.auth
hass # [    5.990722] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_0) [homeassistant.loader] Loaded config from homeassistant.components.config
hass # [    5.992177] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_3) [homeassistant.loader] Loaded device_automation from homeassistant.components.device_automation
hass # [    5.993794] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_1) [homeassistant.loader] Loaded lovelace from homeassistant.components.lovelace
hass # [    5.995001] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_2) [homeassistant.loader] Loaded onboarding from homeassistant.components.onboarding
hass # [    6.000162] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_0) [homeassistant.loader] Loaded person from homeassistant.components.person
hass # [    6.000976] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_3) [homeassistant.loader] Loaded image from homeassistant.components.image
hass # [    6.001750] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_1) [homeassistant.loader] Loaded search from homeassistant.components.search
hass # [    6.003573] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_2) [homeassistant.loader] Loaded websocket_api from homeassistant.components.websocket_api
hass # [    6.005409] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_0) [homeassistant.loader] Loaded system_log from homeassistant.components.system_log
hass # [    6.007899] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_3) [homeassistant.loader] Loaded cloud from homeassistant.components.cloud
hass # [    6.008720] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_1) [homeassistant.loader] Loaded webhook from homeassistant.components.webhook
hass # [    6.010566] hass[722]: 2021-03-03 23:58:00 INFO (SyncWorker_2) [homeassistant.loader] Loaded alexa from homeassistant.components.alexa
hass # [    6.012345] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.bootstrap] Domains to be set up: {'image', 'cloud', 'device_automation', 'auth', 'lovelace', 'person', 'search', 'webhook', 'api', 'config', 'alexa', 'onboarding', 'frontend', 'websocket_api', 'system_log', 'safe_mode', 'persistent_notification', 'http'}
hass # [    6.015901] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.bootstrap] Setting up logging: {'system_log'}
hass # [    6.016635] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setting up http
hass # [    6.018337] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Error during setup of component http
hass # [    6.020910] hass[722]: Traceback (most recent call last):
hass # [    6.021378] hass[722]:   File "/nix/store/gvzp61ynjg1c9dr2jba4ja2swlbmm90l-homeassistant-2021.3.0/lib/python3.8/site-packages/homeassistant/setup.py", line 213, in _async_setup_component
hass # [    6.023949] hass[722]:     result = await task
hass # [    6.024384] hass[722]:   File "/nix/store/gvzp61ynjg1c9dr2jba4ja2swlbmm90l-homeassistant-2021.3.0/lib/python3.8/site-packages/homeassistant/components/http/__init__.py", line 210, in async_setup
hass # [    6.026205] hass[722]:     server = HomeAssistantHTTP(
hass # [    6.026791] hass[722]:   File "/nix/store/gvzp61ynjg1c9dr2jba4ja2swlbmm90l-homeassistant-2021.3.0/lib/python3.8/site-packages/homeassistant/components/http/__init__.py", line 316, in __init__
hass # [    6.028530] hass[722]:     setup_cors(app, cors_origins)
hass # [    6.029462] hass[722]:   File "/nix/store/gvzp61ynjg1c9dr2jba4ja2swlbmm90l-homeassistant-2021.3.0/lib/python3.8/site-packages/homeassistant/components/http/cors.py", line 26, in setup_cors
hass # [    6.031272] hass[722]:     import aiohttp_cors
hass # [    6.031698] hass[722]: ModuleNotFoundError: No module named 'aiohttp_cors'
hass # [    6.032261] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of system_log. Setup failed for dependencies: http
hass # [    6.033141] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for system_log: Could not set up all dependencies.
hass # [    6.033976] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.bootstrap] Setting up stage 1: {'cloud', 'image', 'device_automation', 'auth', 'lovelace', 'webhook', 'person', 'search', 'system_log', 'alexa', 'onboarding', 'frontend', 'websocket_api', 'api', 'config', 'http'}
hass # [    6.035361] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setting up device_automation
hass # [    6.036074] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setup of domain device_automation took 0.0 seconds
hass # [    6.036845] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setting up lovelace
hass # [    6.037484] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.setup] Setup of domain lovelace took 0.0 seconds
hass # [    6.038243] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of image. Setup failed for dependencies: http
hass # [    6.039171] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for image: Could not set up all dependencies.
hass # [    6.039995] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of auth. Setup failed for dependencies: http
hass # [    6.040861] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for auth: Could not set up all dependencies.
hass # [    6.041664] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of webhook. Setup failed for dependencies: http
hass # [    6.042631] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for webhook: Could not set up all dependencies.
hass # [    6.043465] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of alexa. Setup failed for dependencies: http
hass # [    6.044353] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for alexa: Could not set up all dependencies.
hass # [    6.045184] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of websocket_api. Setup failed for dependencies: http
hass # [    6.046142] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for websocket_api: Could not set up all dependencies.
hass # [    6.047063] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of api. Setup failed for dependencies: http
hass # [    6.047959] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for api: Could not set up all dependencies.
hass # [    6.048780] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of config. Setup failed for dependencies: http
hass # [    6.049675] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for config: Could not set up all dependencies.
hass # [    6.050509] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of person. Setup failed for dependencies: image
hass # [    6.051456] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for person: Could not set up all dependencies.
hass # [    6.052311] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of cloud. Setup failed for dependencies: http, webhook, alexa
hass # [    6.053262] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for cloud: Could not set up all dependencies.
hass # [    6.054071] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of search. Setup failed for dependencies: websocket_api
hass # [    6.055005] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for search: Could not set up all dependencies.
hass # [    6.055954] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of onboarding. Setup failed for dependencies: auth, http, person
hass # [    6.056956] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for onboarding: Could not set up all dependencies.
hass # [    6.057795] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of frontend. Setup failed for dependencies: api, auth, config, http, onboarding, search, system_log, websocket_api
hass # [    6.058952] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for frontend: Could not set up all dependencies.
hass # [    6.059784] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.bootstrap] Setting up stage 2: {'safe_mode', 'persistent_notification'}
hass # [    6.060690] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of safe_mode. Setup failed for dependencies: frontend, cloud
hass # [    6.061661] hass[722]: 2021-03-03 23:58:00 ERROR (MainThread) [homeassistant.setup] Setup failed for safe_mode: Could not set up all dependencies.
hass # [    6.062478] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.bootstrap] Home Assistant initialized in 0.06s
hass # [    6.063211] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.core] Starting Home Assistant
hass # [    6.063888] hass[722]: 2021-03-03 23:58:00 INFO (MainThread) [homeassistant.core] Timer:starting
```
