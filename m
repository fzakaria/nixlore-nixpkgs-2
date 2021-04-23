From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Fri, 23 Apr 2021 01:44:26 +0000
Message-ID: <103049.c825323810@nixpkgs.nixlore.dev>
In-Reply-To: <103049@nixpkgs.nixlore.dev>
References: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049#issuecomment-825323810
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayland works on latest unstable chrome, but rendering falls back to software.

```
Data exported | 2021-04-23T01:39:17.695Z
-- | --
Chrome version | Chrome/91.0.4472.19
Operating system | Linux 5.10.29
Software rendering list URL | https://chromium.googlesource.com/chromium/src/+/1bf021f248676a0b2ab3ee0561d83a59e424c23e/gpu/config/software_rendering_list.json
Driver bug list URL | https://chromium.googlesource.com/chromium/src/+/1bf021f248676a0b2ab3ee0561d83a59e424c23e/gpu/config/gpu_driver_bug_list.json
ANGLE commit id | 242d79eb989c
2D graphics backend | Skia/91 b99622c05aa071606921ab35a4b59fba5305669d
Command Line | /nix/store/r3ya2bfx104phcm5qgmlff0c6pxmpiy8-google-chrome-dev-91.0.4472.19/share/google/chrome-unstable/google-chrome-unstable --enable-features=UseOzonePlatform --ozone-platform=wayland --flag-switches-begin --flag-switches-end
```

Log Messages
```
[7998:7998:0423/103842.020659:ERROR:gpu_info_collector.cc(68)] : gl::GLContext::CreateOffscreenGLSurface failed
[7998:7998:0423/103842.020747:ERROR:gpu_info_collector.cc(287)] : Could not create surface for info collection.
[7998:7998:0423/103842.020770:ERROR:gpu_init.cc(77)] : CollectGraphicsInfo failed.
[7998:7998:0423/103842.021668:ERROR:viz_main_impl.cc(160)] : Exiting GPU process due to errors during initialization
GpuProcessHost: The GPU process exited normally. Everything is okay.
[8101:8101:0423/103842.070055:ERROR:gpu_init.cc(440)] : Passthrough is not supported, GL is swiftshader
[8101:8101:0423/103842.072604:ERROR:sandbox_linux.cc(374)] : InitializeSandbox() called with multiple threads in process gpu-process.
```
