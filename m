From: "danielpza" <danielpza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cider: unable to start with --ozone-platform=wayland
Date: Wed, 16 Oct 2024 23:38:35 +0000
Message-ID: <204488.c2418144242@nixpkgs.nixlore.dev>
In-Reply-To: <204488@nixpkgs.nixlore.dev>
References: <204488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204488#issuecomment-2418144242
X-GitHub-Login: danielpza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danielpza have you tried with NIXOS_OZONE_WL=1 ?

This is what I get:
NIXOS_OZONE_WL=1 nix run nixpkgs#cider
```
❯ NIXOS_OZONE_WL=1 nix run nixpkgs#cider 
[19:33:40.711] [info]  [AppEvents] App started
[19:33:40.778] [info]  [PluginHandler] Loaded plugins: []
[12180:1016/193341.099388:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= YUV_420_BIPLANAR and usage=GPU_READ_CPU_READ_WRITE
[19:33:41.823] [info]  [AppEvents] App ready
[19:33:41.823] [info]  [Cider] Application is Ready. Creating Window.
[19:33:41.823] [info]  aa
[19:33:41.824] [info]  [Cider] Creating Window.
[19:33:41.830] [info]  Setting up handlers for local files
[19:33:41.835] [info]  [Connect] Auth URL: https://connect.cidercollective.dev/callback/discord?app=cider&appPort=9000
[19:33:41.915] [info]  WebSocketServer started on port: 26369
[19:33:41.923] [info]  [Cider][Widevine] Status: {
  oimompecagnajdejgnnjijobebaeigek: {
    status: 'new',
    title: 'Widevine Content Decryption Module',
    version: '4.10.2830.0'
  }
}
[19:33:41.941] [info]  {
  auxAttributes: {
    amdSwitchable: false,
    canSupportThreadedTextureMailbox: false,
    glImplementationParts: '(gl=none,angle=none)',
    glResetNotificationStrategy: 0,
    inProcessGpu: true,
    initializationTime: 0,
    isAsan: false,
    isClangCoverage: false,
    jpegDecodeAcceleratorSupported: false,
    optimus: false,
    passthroughCmdDecoder: false,
    sandboxed: false,
    subpixelFontRendering: true,
    targetCpuBits: 64,
    visibilityCallbackCallCount: 0
  },
  gpuDevice: [
    {
      active: true,
      cudaComputeCapabilityMajor: 0,
      deviceId: 32069,
      gpuPreference: 0,
      vendorId: 32902
    }
  ]
}
[19:33:41.942] [info]  From here can you check for real changes, the initial scan has been completed.
[19:33:41.943] [info]  Cider client port: 9000
[19:33:41.945] [info]  Cider remote port: 6942
[19:33:41.946] [info]  remote broadcasted
This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). The promise rejected with the reason:
TypeError: Cannot read properties of undefined (reading '0')
    at Function.getLocale (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/base/utils.ts:122:29)
    at AppEvents.setTray (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/base/app.ts:326:23)
    at AppEvents.InitTray (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/base/app.ts:282:10)
    at AppEvents.bwCreated (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/base/app.ts:154:12)
    at file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/index.ts:60:11
    at processTicksAndRejections (node:internal/process/task_queues:95:5)
[19:34:11.042] [error] [chromecast.js] An error was encountered: TypeError: Cannot read properties of undefined (reading 'webContents')
[19:34:11.042] [error] TypeError: Cannot read properties of undefined (reading 'webContents')
    at ChromecastPlugin.onRendererReady (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/plugins/chromecast.ts:350:15)
    at Plugins.callPlugins (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/base/plugins.ts:108:42)
    at file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/index.ts:77:13
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:84060)
    at WebContents.emit (node:events:518:28)
    at WebContents.emit (node:domain:488:12)
    at WebContents.emitter.emit (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/node_modules/@sentry/electron/src/main/integrations/electron-breadcrumbs.ts:146:16)

```
I see the icon in the system tray, but no window appear.

I also tried `env -u NIXOS_OZONE_WL nix run nixpkgs#cider -- --use-gl=desktop` and doesn't work either.

env -u NIXOS_OZONE_WL nix run nixpkgs#cider -- --use-gl=desktop
```
❯ env -u NIXOS_OZONE_WL nix run nixpkgs#cider -- --use-gl=desktop
[19:37:35.451] [info]  [AppEvents] App started
[19:37:35.518] [info]  [PluginHandler] Loaded plugins: []
[12847:1016/193735.567783:ERROR:gl_factory.cc(120)] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default),(gl=egl-gles2,angle=none)].
[12847:1016/193735.568824:ERROR:viz_main_impl.cc(198)] Exiting GPU process due to errors during initialization
[12866:1016/193735.709560:ERROR:gl_factory.cc(120)] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default),(gl=egl-gles2,angle=none)].
[12866:1016/193735.710606:ERROR:viz_main_impl.cc(198)] Exiting GPU process due to errors during initialization
[12875:1016/193735.792291:ERROR:gl_factory.cc(120)] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default),(gl=egl-gles2,angle=none)].
[12875:1016/193735.793533:ERROR:viz_main_impl.cc(198)] Exiting GPU process due to errors during initialization
[19:37:36.226] [info]  [AppEvents] App ready
[19:37:36.226] [info]  [Cider] Application is Ready. Creating Window.
[19:37:36.227] [info]  aa
[19:37:36.227] [info]  [Cider] Creating Window.
[19:37:36.233] [info]  Setting up handlers for local files
[19:37:36.238] [info]  [Connect] Auth URL: https://connect.cidercollective.dev/callback/discord?app=cider&appPort=9000
[19:37:36.309] [info]  WebSocketServer started on port: 26369
[19:37:36.313] [info]  [Cider][Widevine] Status: {
  oimompecagnajdejgnnjijobebaeigek: {
    status: 'new',
    title: 'Widevine Content Decryption Module',
    version: '4.10.2830.0'
  }
}
[19:37:36.332] [info]  {
  auxAttributes: {
    amdSwitchable: false,
    canSupportThreadedTextureMailbox: false,
    glImplementationParts: '(gl=none,angle=none)',
    glResetNotificationStrategy: 0,
    inProcessGpu: true,
    initializationTime: 0,
    isAsan: false,
    isClangCoverage: false,
    jpegDecodeAcceleratorSupported: false,
    optimus: false,
    passthroughCmdDecoder: false,
    sandboxed: false,
    subpixelFontRendering: true,
    targetCpuBits: 64,
    visibilityCallbackCallCount: 0
  },
  gpuDevice: [
    {
      active: true,
      cudaComputeCapabilityMajor: 0,
      deviceId: 32069,
      gpuPreference: 0,
      vendorId: 32902
    }
  ]
}
[19:37:36.333] [info]  From here can you check for real changes, the initial scan has been completed.
[19:37:36.333] [info]  Cider client port: 9000
[19:37:36.335] [info]  Cider remote port: 6942
[19:37:36.337] [info]  remote broadcasted
This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). The promise rejected with the reason:
TypeError: Cannot read properties of undefined (reading '0')
    at Function.getLocale (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/base/utils.ts:122:29)
    at AppEvents.setTray (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/base/app.ts:326:23)
    at AppEvents.InitTray (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/base/app.ts:282:10)
    at AppEvents.bwCreated (file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/base/app.ts:154:12)
    at file:///nix/store/bwdadna124h56mir93r214pqnz7d827v-cider-1.6.3-extracted/resources/app.asar/src/main/index.ts:60:11
    at processTicksAndRejections (node:internal/process/task_queues:95:5)
```
