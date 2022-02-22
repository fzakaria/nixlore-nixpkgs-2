From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack crashes at start
Date: Tue, 22 Feb 2022 17:38:10 +0000
Message-ID: <161402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161402
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. slack
2. crashes

### Additional context

I'm on 21.11 Wayland but unstable channel slack.
Only recently did slack begin to crash. I have 3 different 4.23 slacks and the one that doesn't crash is `/nix/store/y7m50zjsnl7kdqp219vxg9hdw4saiknz-slack-4.23.0/bin/slack`, which I built on Feb 13 via home-manager. I don't know how to get back the nixpkgs commit from that build :-/

NIXOS_OZONE makes no difference, it crashes before that.

Output:
```
$ /nix/store/8jpil83x4wnpgliqfi4bvs0ldyyjazsx-slack-4.23.0/bin/slack
Initializing local storage instance
(electron) Sending uncompressed crash reports is deprecated and will be removed in a future version of Electron. Set { compress: true } to opt-in to the new behavior. Crash reports will be uploaded gzipped, which most crash reporting servers support.
[782641:0222/182359.537485:ERROR:gpu_init.cc(457)] Passthrough is not supported, GL is egl, ANGLE is 
[782641:0222/182359.540799:ERROR:sandbox_linux.cc(376)] InitializeSandbox() called with multiple threads in process gpu-process.
[02/22/22, 18:23:59:601] info: 
╔══════════════════════════════════════════════╗
║      Slack 4.23.0, linux 5.10.99 on x64      ║
╚══════════════════════════════════════════════╝ 
[02/22/22, 18:23:59:601] info: Configured logger via 
{
  "enableConsoleTransport": true,
  "identifierOverride": "webapp-service-worker-console",
  "shouldUseNewBackend": false,
  "loggerInstanceCount": 2
}
[02/22/22, 18:23:59:601] info: Predefined values for process 
{
  "NODE_ENV": "production",
  "platform": "linux",
  "type": "browser",
  "timeZone": "Europe/Brussels",
  "PACKAGE_MANIFEST.productName": "Slack",
  "PACKAGE_MANIFEST.version": "4.23.0",
  "PACKAGE_MANIFEST.commit": "8c4b013",
  "PACKAGE_MANIFEST.branch": "HEAD"
}
[782594:0222/182359.623586:ERROR:browser_main_loop.cc(269)] Gtk: gtk_widget_add_accelerator: assertion 'GTK_IS_ACCEL_GROUP (accel_group)' failed
[782594:0222/182359.623643:ERROR:browser_main_loop.cc(269)] Gtk: gtk_widget_add_accelerator: assertion 'GTK_IS_ACCEL_GROUP (accel_group)' failed
[782594:0222/182359.630989:ERROR:cursor_loader.cc(114)] Failed to load a platform cursor of type kNull
Segmentation fault (core dumped)
```

The working slack outputs this:
```
$ /nix/store/y7m50zjsnl7kdqp219vxg9hdw4saiknz-slack-4.23.0/bin/slack
Initializing local storage instance
(electron) Sending uncompressed crash reports is deprecated and will be removed in a future version of Electron. Set { compress: true } to opt-in to the new behavior. Crash reports will be uploaded gzipped, which most crash reporting servers support.
[782882:0222/182413.066023:ERROR:gpu_init.cc(457)] Passthrough is not supported, GL is egl, ANGLE is 
[782882:0222/182413.069877:ERROR:sandbox_linux.cc(376)] InitializeSandbox() called with multiple threads in process gpu-process.
[02/22/22, 18:24:13:116] info: 
╔══════════════════════════════════════════════╗
║      Slack 4.23.0, linux 5.10.99 on x64      ║
╚══════════════════════════════════════════════╝ 
[02/22/22, 18:24:13:116] info: Configured logger via 
{
  "enableConsoleTransport": true,
  "identifierOverride": "webapp-service-worker-console",
  "shouldUseNewBackend": false,
  "loggerInstanceCount": 2
}
[02/22/22, 18:24:13:116] info: Predefined values for process 
{
  "NODE_ENV": "production",
  "platform": "linux",
  "type": "browser",
  "timeZone": "Europe/Brussels",
  "PACKAGE_MANIFEST.productName": "Slack",
  "PACKAGE_MANIFEST.version": "4.23.0",
  "PACKAGE_MANIFEST.commit": "8c4b013",
  "PACKAGE_MANIFEST.branch": "HEAD"
}
[782835:0222/182413.144294:ERROR:browser_main_loop.cc(269)] Gtk: gtk_widget_add_accelerator: assertion 'GTK_IS_ACCEL_GROUP (accel_group)' failed
[782835:0222/182413.144397:ERROR:browser_main_loop.cc(269)] Gtk: gtk_widget_add_accelerator: assertion 'GTK_IS_ACCEL_GROUP (accel_group)' failed
[782835:0222/182413.153040:ERROR:cursor_loader.cc(114)] Failed to load a platform cursor of type kNull
[02/22/22, 18:24:13:201] info: Boots up new service worker version 
{
  "scriptUrl": "https://app.slack.com/service-worker.js",
  "scope": "https://app.slack.com/",
  "renderProcessId": 4,
  "versionId": 1
}
[02/22/22, 18:24:13:202] info: Feb-22 18:24:13.200 [SERVICE-WORKER] normalizing request URL for cache https://app.slack.com/client/T5U1HAHFD 
{
  "versionId": 1
}
[02/22/22, 18:24:13:243] info: Feb-22 18:24:13.241 [SERVICE-WORKER] responding from cache (normalized) /boot/client.html 
{
  "versionId": 1
}
[782835:0222/182413.305509:ERROR:browser_main_loop.cc(269)] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
[782835:0222/182413.305755:ERROR:browser_main_loop.cc(269)] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
[02/22/22, 18:24:13:341] info: Feb-22 18:24:13.340 [SERVICE-WORKER] responding from cache https://a.slack-edge.com/bv1-9/lato-regular-d9ce515.woff2 
{
  "versionId": 1
}
[...]
```

### Notify maintainers
@mmahut

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161402
