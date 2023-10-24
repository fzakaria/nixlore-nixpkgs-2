From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: fix libindicator and screenshare, add wayland support
Date: Tue, 24 Oct 2023 19:44:18 +0000
Message-ID: <246852.c1777917247@nixpkgs.nixlore.dev>
In-Reply-To: <246852@nixpkgs.nixlore.dev>
References: <246852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246852#issuecomment-1777917247
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an empty window with following errors in the terminal:
```
kdn@krul ~> rambox --trace-warnings
Widevine installation encountered an error: TypeError: Cannot read properties of undefined (reading 'whenReady')
[985607:1024/211819.725828:ERROR:platform_shared_memory_region_posix.cc(214)] Creating shared memory in /dev/shm/.org.chromium.Chromium.CRn1TU failed: No such file or directory (2)
[985607:1024/211819.725933:ERROR:platform_shared_memory_region_posix.cc(217)] Unable to access(W_OK|X_OK) /dev/shm: No such file or directory (2)
[985607:1024/211819.725965:FATAL:platform_shared_memory_region_posix.cc(219)] This is frequently caused by incorrect permissions on /dev/shm.  Try 'sudo chmod 1777 /dev/shm' to fix.
(node:985546) UnhandledPromiseRejectionWarning: Error: ERR_FAILED (-2) loading 'file:///nix/store/y0vb2zg6zkyviw58an6lhd18lk67ffvj-rambox-2.1.5/share/rambox/resources/app.asar/loading.html'
    at rejectAndCleanup (node:electron/js2c/browser_init:2:84559)
    at WebContents.stopLoadingListener (node:electron/js2c/browser_init:2:84946)
    at WebContents.emit (node:events:514:28)
    at emitUnhandledRejectionWarning (node:internal/process/promises:200:15)
    at processPromiseRejections (node:internal/process/promises:296:13)
    at process.processTicksAndRejections (node:internal/process/task_queues:96:32)
(node:985546) Error: ERR_FAILED (-2) loading 'file:///nix/store/y0vb2zg6zkyviw58an6lhd18lk67ffvj-rambox-2.1.5/share/rambox/resources/app.asar/loading.html'
    at rejectAndCleanup (node:electron/js2c/browser_init:2:84559)
    at WebContents.stopLoadingListener (node:electron/js2c/browser_init:2:84946)
    at WebContents.emit (node:events:514:28)
```
after updating to 2.2.1 at https://github.com/nazarewk-iac/nix-configs/commit/78215d197a144f319ca3134a0be939d1096d0176 I'm still getting empty window, but only 1 error:
```
kdn@krul ~> rambox-wayland 
Widevine installation encountered an error: TypeError: Cannot read properties of undefined (reading 'whenReady')
^C^C⏎   
```

seems like widevine is disabled in electron?
https://github.com/NixOS/nixpkgs/blob/0e1174ccb785700a1e1fecbdb6523359fcf9ff59/pkgs/development/tools/electron/common.nix#L165-L165
