From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams-for-linux: 1.2.8 -> 1.3.2
Date: Wed, 06 Sep 2023 06:14:33 +0000
Message-ID: <249081.c1707732925@nixpkgs.nixlore.dev>
In-Reply-To: <249081@nixpkgs.nixlore.dev>
References: <249081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249081#issuecomment-1707732925
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR causes Teams to simply not work for me. It'll load to the login screen then exit as soon as it's the active window, citing `Renderer process crashed`:

```[DEBUG] configPath:,/home/arcayr/.config/teams-for-linux
[DEBUG] configFile:,[object Object]
[DEBUG] Fetching custom background configuration from 'http://localhost/config.json'
[59372:0906/155717.567697:WARNING:bluez_dbus_manager.cc(247)] Floss manager not present, cannot set Floss enable/disable.
[DEBUG] Custom background service url is 'http://localhost'
[DEBUG] processArgs:,/nix/store/lkixqwq4dhl25w9xn52dh75hci3m1l19-electron-26.1.0/lib/electron/.electron-wrapped,/nix/store/446ydh61n0c6ra0gfz96rwh3xm90ibrm-teams-for-linux-1.3.8/share/teams-for-linux/app.asar,--clearStorage,--appLogLevels=debug,--disable-gpu-compositing,--enable-logging
[59438:0906/155717.618221:WARNING:sandbox_linux.cc(393)] InitializeSandbox() called with multiple threads in process gpu-process.
[DEBUG] Spellchecker is disabled!
[59372:0906/155717.808327:INFO:CONSOLE(0)] "Unrecognized Content-Security-Policy directive 'prefetch-src'.", source: https://teams.microsoft.com/ (0)
[DEBUG] GetSystemIdleState => IdleTimeout: 300s, IdleTimeoutPollInterval: 10s, ActiveCheckPollInterval: 2s, IdleTime: 0s, IdleState: 'active'
[59372:0906/155717.891351:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.ScreenSaver.GetActive: object_path= /org/freedesktop/ScreenSaver: org.freedesktop.DBus.Error.NotSupported: This method is not implemented
[59372:0906/155718.295094:INFO:CONSOLE(1137)] "AUTHSTRAPMSAL: Main handleWindow", source: https://statics.teams.cdn.office.net/authstrapjs/auth-js/authstrap_m1.js (1137)
[59372:0906/155718.295117:INFO:CONSOLE(1137)] "AUTHSTRAPMSAL: Environment: audience: organizations, common front door: primary", source: https://statics.teams.cdn.office.net/authstrapjs/auth-js/authstrap_m1.js (1137)
[59372:0906/155718.295576:INFO:CONSOLE(1137)] "AUTHSTRAPMSAL: Account profile not found", source: https://statics.teams.cdn.office.net/authstrapjs/auth-js/authstrap_m1.js (1137)
[59372:0906/155718.295772:INFO:CONSOLE(1137)] "AUTHSTRAPMSAL: Logging user in", source: https://statics.teams.cdn.office.net/authstrapjs/auth-js/authstrap_m1.js (1137)
[59372:0906/155718.296030:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose LoginRedirect has been called", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.296370:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose AcquireTokenInteractive has been called", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.296463:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Account set from MSAL Cache", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.296500:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose ExtractADALIdToken has been called", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.296509:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Login call but no token found, proceed to login", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.296771:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose AcquireTokenHelper has been called", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.296781:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Interaction type: redirectInteraction. isLoginCall: true", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.296854:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose No cached metadata for authority", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.297121:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Telemetry Event started: 19fc079d-c8f4-4e53-aec2-ebde781a004c_9f254ae7-a9a7-451c-82d9-a761c8217a61-msal.http_event", source: https://teams.microsoft.com/ (92)
[DEBUG] did-finish-load
[59372:0906/155718.368390:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Telemetry Event stopped: 19fc079d-c8f4-4e53-aec2-ebde781a004c_9f254ae7-a9a7-451c-82d9-a761c8217a61-msal.http_event", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.368579:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Telemetry Event started: 19fc079d-c8f4-4e53-aec2-ebde781a004c_14a560e3-7d83-4b29-8532-8f7b1a3cf4fe-msal.http_event", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.421154:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Telemetry Event stopped: 19fc079d-c8f4-4e53-aec2-ebde781a004c_14a560e3-7d83-4b29-8532-8f7b1a3cf4fe-msal.http_event", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.421275:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Finished building server authentication request", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.421626:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Updating cache entries", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.421678:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Query parameters populated from account", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.421792:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Interaction type redirect but login call is true. State not cached", source: https://teams.microsoft.com/ (92)
[59372:0906/155718.421803:INFO:CONSOLE(92)] "AUTHSTRAPMSAL:MSAL.JS: Wed, 06 Sep 2023 05:57:18 GMT:1.3.4-Verbose Navigating window to urlNavigate", source: https://teams.microsoft.com/ (92)
[DEBUG] GetSystemIdleState => IdleTimeout: 300s, IdleTimeoutPollInterval: 10s, ActiveCheckPollInterval: 2s, IdleTime: 0s, IdleState: 'active'
[DEBUG] did-finish-load
[DEBUG] render-process-gone
[DEBUG] before-quit
[DEBUG] window close
Renderer process crashed - see https://www.electronjs.org/docs/tutorial/application-debugging for potential debugging information.
[DEBUG] window closed
[DEBUG] will-quit
[DEBUG] quit
```

```
[  746.680158] .electron-wrapp[3192]: segfault at 138180001048 ip 000055ab8859fe03 sp 00007ffceb4866e0 error 27 in .electron-wrapped[55ab84c0f000+79e6000] likely on CPU 10 (core 12, socket 0)
```

If I alter the deriv to use `electron_24` instead of `electron`, it works.
