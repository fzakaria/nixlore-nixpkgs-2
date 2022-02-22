From: "paulhersch" <paulhersch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop (electron) audio not working with PipeWire
Date: Tue, 22 Feb 2022 11:47:52 +0000
Message-ID: <146887.c1047715080@nixpkgs.nixlore.dev>
In-Reply-To: <146887@nixpkgs.nixlore.dev>
References: <146887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146887#issuecomment-1047715080
X-GitHub-Login: paulhersch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pipewire config is the Low Latency and Bluetooth config from [the wiki](https://nixos.wiki/wiki/PipeWire) mixed together, will paste below, because maybe i did something wrong there.

Signal output: 
```
Set Windows Application User Model ID (AUMID) { appUserModelId: 'org.whispersystems.signal-desktop' }
NODE_ENV production
NODE_CONFIG_DIR /nix/store/mxhpbdsikpq93dhzn17s7gx84bw8i139-signal-desktop-5.30.0/lib/Signal/resources/app.asar/config
NODE_CONFIG {}
ALLOW_CONFIG_MUTATIONS undefined
HOSTNAME undefined
NODE_APP_INSTANCE undefined
SUPPRESS_NO_CONFIG_WARNING undefined
SIGNAL_ENABLE_HTTP undefined
userData: /home/paul/.config/Signal
config/get: Successfully read user config file
config/get: Successfully read ephemeral config file
making app single instance
{"level":30,"time":"2022-02-22T11:39:55.778Z","pid":238376,"hostname":"snowstorm","msg":"app ready"}
{"level":30,"time":"2022-02-22T11:39:55.778Z","pid":238376,"hostname":"snowstorm","msg":"starting version 5.30.0"}
{"level":30,"time":"2022-02-22T11:39:55.778Z","pid":238376,"hostname":"snowstorm","msg":"media access status [object Undefined] [object Undefined]"}
{"level":30,"time":"2022-02-22T11:39:55.779Z","pid":238376,"hostname":"snowstorm","msg":"MainSQL: updateSchema:\n  Current user_version: 50;\n  Most recent db schema: 50;\n  SQLite version: 3.36.0;\n  SQLCipher version: 4.5.0 community;\n  (deprecated) schema_version: 254;\n"}
{"level":30,"time":"2022-02-22T11:39:55.779Z","pid":238376,"hostname":"snowstorm","msg":"got fast spellcheck setting true"}
{"level":30,"time":"2022-02-22T11:39:55.780Z","pid":238376,"hostname":"snowstorm","msg":"getSystemTraySetting had no flags and did no DB lookups. Returning DoNotUseSystemTray"}
{"level":30,"time":"2022-02-22T11:39:55.780Z","pid":238376,"hostname":"snowstorm","msg":"Initializing BrowserWindow config: {\"show\":false,\"width\":852,\"height\":668,\"minWidth\":712,\"minHeight\":550,\"autoHideMenuBar\":false,\"titleBarStyle\":\"default\",\"backgroundColor\":\"#3a76f0\",\"webPreferences\":{\"devTools\":false,\"spellcheck\":true,\"nodeIntegration\":false,\"nodeIntegrationInWorker\":false,\"contextIsolation\":false,\"preload\":\"[REDACTED]/preload.bundle.js\",\"nativeWindowOpen\":true,\"backgroundThrottling\":false,\"enablePreferredSizeMode\":true},\"icon\":\"[REDACTED]/images/signal-logo-desktop-linux.png\",\"x\":1694,\"y\":44}"}
[238441:0222/123955.783065:ERROR:sandbox_linux.cc(376)] InitializeSandbox() called with multiple threads in process gpu-process.
{"level":30,"time":"2022-02-22T11:39:55.805Z","pid":238376,"hostname":"snowstorm","msg":"spellcheck: user locale: de"}
{"level":30,"time":"2022-02-22T11:39:55.806Z","pid":238376,"hostname":"snowstorm","msg":"spellcheck: available spellchecker languages:  [\"af\",\"bg\",\"ca\",\"cs\",\"cy\",\"da\",\"de\",\"de-DE\",\"el\",\"en-AU\",\"en-CA\",\"en-GB\",\"en-GB-oxendict\",\"en-US\",\"es\",\"es-419\",\"es-AR\",\"es-ES\",\"es-MX\",\"es-US\",\"et\",\"fa\",\"fo\",\"fr\",\"fr-FR\",\"he\",\"hi\",\"hr\",\"hu\",\"hy\",\"id\",\"it\",\"it-IT\",\"ko\",\"lt\",\"lv\",\"nb\",\"nl\",\"pl\",\"pt\",\"pt-BR\",\"pt-PT\",\"ro\",\"ru\",\"sh\",\"sk\",\"sl\",\"sq\",\"sr\",\"sv\",\"ta\",\"tg\",\"tr\",\"uk\",\"vi\"]"}
{"level":30,"time":"2022-02-22T11:39:55.806Z","pid":238376,"hostname":"snowstorm","msg":"spellcheck: setting languages to:  [\"de\"]"}
{"level":30,"time":"2022-02-22T11:39:55.813Z","pid":238376,"hostname":"snowstorm","msg":"got fast spellcheck setting true"}
{"level":30,"time":"2022-02-22T11:39:55.823Z","pid":238376,"hostname":"snowstorm","msg":"System tray service: created"}
{"level":30,"time":"2022-02-22T11:39:55.824Z","pid":238376,"hostname":"snowstorm","msg":"System tray service: updating main window. Previously, there was not a window, and now there is"}
{"level":30,"time":"2022-02-22T11:39:55.824Z","pid":238376,"hostname":"snowstorm","msg":"System tray service: rendering no tray"}
{"level":30,"time":"2022-02-22T11:39:55.824Z","pid":238376,"hostname":"snowstorm","msg":"Begin ensuring permissions"}
{"level":30,"time":"2022-02-22T11:39:55.829Z","pid":238376,"hostname":"snowstorm","msg":"Ensuring file permissions for 4 files"}
{"level":30,"time":"2022-02-22T11:39:55.830Z","pid":238376,"hostname":"snowstorm","msg":"Finish ensuring permissions in 6ms"}
{"level":30,"time":"2022-02-22T11:39:56.327Z","pid":238376,"hostname":"snowstorm","msg":"Updating BrowserWindow config: %s {\"maximized\":true,\"autoHideMenuBar\":false,\"fullscreen\":false,\"width\":852,\"height\":450,\"x\":1694,\"y\":976}"}
{"level":30,"time":"2022-02-22T11:39:56.328Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saving ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:39:56.328Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saved ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:39:56.635Z","pid":238376,"hostname":"snowstorm","msg":"main window is ready-to-show"}
{"level":30,"time":"2022-02-22T11:39:56.635Z","pid":238376,"hostname":"snowstorm","msg":"showing main window"}
{"level":30,"time":"2022-02-22T11:39:56.635Z","pid":238376,"hostname":"snowstorm","msg":"System tray service: rendering no tray"}
{"level":30,"time":"2022-02-22T11:39:56.937Z","pid":238376,"hostname":"snowstorm","msg":"sending `database-ready`"}
{"level":30,"time":"2022-02-22T11:39:56.985Z","pid":238376,"hostname":"snowstorm","msg":"Prevent display sleep service: allowing display sleep"}
{"level":30,"time":"2022-02-22T11:39:57.522Z","pid":238376,"hostname":"snowstorm","msg":"updater/start: Updates disabled - not starting new version checks"}
{"level":30,"time":"2022-02-22T11:39:57.590Z","pid":238376,"hostname":"snowstorm","msg":"App loaded - time: 1815"}
{"level":30,"time":"2022-02-22T11:39:57.590Z","pid":238376,"hostname":"snowstorm","msg":"SQL init - time: 38"}
{"level":30,"time":"2022-02-22T11:39:57.590Z","pid":238376,"hostname":"snowstorm","msg":"Preload - time: 510"}
{"level":30,"time":"2022-02-22T11:39:57.590Z","pid":238376,"hostname":"snowstorm","msg":"WebSocket connect - time: 790"}
{"level":30,"time":"2022-02-22T11:39:57.590Z","pid":238376,"hostname":"snowstorm","msg":"Processed count: 0"}
{"level":30,"time":"2022-02-22T11:39:57.590Z","pid":238376,"hostname":"snowstorm","msg":"Messages per second: 0"}
{"level":30,"time":"2022-02-22T11:43:58.789Z","pid":238376,"hostname":"snowstorm","msg":"Updating BrowserWindow config: %s {\"maximized\":true,\"autoHideMenuBar\":false,\"fullscreen\":false,\"width\":1210,\"height\":450,\"x\":1336,\"y\":976}"}
{"level":30,"time":"2022-02-22T11:43:58.790Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saving ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:43:58.790Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saved ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:43:59.868Z","pid":238376,"hostname":"snowstorm","msg":"Updating BrowserWindow config: %s {\"maximized\":true,\"autoHideMenuBar\":false,\"fullscreen\":false,\"width\":1269,\"height\":307,\"x\":1277,\"y\":1119}"}
{"level":30,"time":"2022-02-22T11:43:59.868Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saving ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:43:59.869Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saved ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:44:02.064Z","pid":238376,"hostname":"snowstorm","msg":"Updating BrowserWindow config: %s {\"maximized\":true,\"autoHideMenuBar\":false,\"fullscreen\":false,\"width\":1269,\"height\":307,\"x\":1277,\"y\":1119}"}
{"level":30,"time":"2022-02-22T11:44:02.064Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saving ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:44:02.064Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saved ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:44:05.130Z","pid":238376,"hostname":"snowstorm","msg":"Updating BrowserWindow config: %s {\"maximized\":false,\"autoHideMenuBar\":false,\"fullscreen\":false,\"width\":852,\"height\":668,\"x\":854,\"y\":401}"}
{"level":30,"time":"2022-02-22T11:44:05.130Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saving ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:44:05.130Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saved ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:44:06.145Z","pid":238376,"hostname":"snowstorm","msg":"Updating BrowserWindow config: %s {\"maximized\":false,\"autoHideMenuBar\":false,\"fullscreen\":false,\"width\":852,\"height\":668,\"x\":260,\"y\":216}"}
{"level":30,"time":"2022-02-22T11:44:06.145Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saving ephemeral config to disk"}
{"level":30,"time":"2022-02-22T11:44:06.146Z","pid":238376,"hostname":"snowstorm","msg":"config/set: Saved ephemeral config to disk"}
```
I opened it, went to a chat with voicemassages and then played one. I dont know if any of this output is really relevant because i never debugged it before, but doesnt really look odd to me.

Pipewire config:
```
services.pipewire = {
	enable = true;
	alsa.enable = true;
	alsa.support32Bit = true;
	pulse.enable = true;
	jack.enable = true;
	media-session.config.bluez-monitor.rules = [
    		{
      		# Matches all cards
     		matches = [ { "device.name" = "~bluez_card.*"; } ];
      			actions = {
   			   	"update-props" = {
          				"bluez5.reconnect-profiles" = [ "hfp_hf" "hsp_hs" "a2dp_sink" ];
          				# mSBC is not expected to work on all headset + adapter combinations.
          				"bluez5.msbc-support" = true;
          				# SBC-XQ is not expected to work on all headset + adapter combinations.
          				"bluez5.sbc-xq-support" = true;
        			};
      			};
    		}
    		{
      			matches = [
        			# Matches all sources
        			{ "node.name" = "~bluez_input.*"; }
        			# Matches all outputs
        			{ "node.name" = "~bluez_output.*"; }
      			];
      			actions = {
        		"node.pause-on-idle" = false;
      			};
    		}
  	];
	config.pipewire-pulse = {
		"context.properties" = {
			"log.level" = 2;
    		};
    		"context.modules" = [
      		{
        		name = "libpipewire-module-rtkit";
        		args = {
          			"nice.level" = -15;
          			"rt.prio" = 88;
          			"rt.time.soft" = 200000;
          			"rt.time.hard" = 200000;
        			};
        		flags = [ "ifexists" "nofail" ];
      		}
      		{ name = "libpipewire-module-protocol-native"; }
      		{ name = "libpipewire-module-client-node"; }
      		{ name = "libpipewire-module-adapter"; }
      		{ name = "libpipewire-module-metadata"; }
      		{
        		name = "libpipewire-module-protocol-pulse";
        		args = {
          			"pulse.min.req" = "32/48000";
          			"pulse.default.req" = "32/48000";
          			"pulse.max.req" = "32/48000";
          			"pulse.min.quantum" = "32/48000";
          			"pulse.max.quantum" = "32/48000";
          			"server.address" = [ "unix:native" ];
        		};
      		}
    		];
    		"stream.properties" = {
      		"node.latency" = "32/48000";
      		"resample.quality" = 1;
    		};
  	};
  };
```
