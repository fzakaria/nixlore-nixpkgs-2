From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Fri, 28 May 2021 18:36:52 +0000
Message-ID: <103049.c850597610@nixpkgs.nixlore.dev>
In-Reply-To: <103049@nixpkgs.nixlore.dev>
References: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049#issuecomment-850597610
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current output, just for the record (GPU driver: `r600`, flags: `--enable-features=UseOzonePlatform --ozone-platform=wayland --disable-gpu-memory-buffer-video-frames`).

Current output of `google-chrome-91.0.4472.77` (only works via `--disable-gpu`):
Note: This obviously shouldn't try to open the X display.
```
[17210:17210:0528/203201.787071:ERROR:angle_platform_impl.cc(44)] Display.cpp:840 (initialize): ANGLE Display::initialize error 12289: Could not open the default X display.
[17210:17210:0528/203201.787377:ERROR:gl_surface_egl.cc(780)] EGL Driver message (Critical) eglInitialize: Could not open the default X display.
[17210:17210:0528/203201.787454:ERROR:gl_surface_egl.cc(1373)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[17210:17210:0528/203201.787532:ERROR:angle_platform_impl.cc(44)] Display.cpp:840 (initialize): ANGLE Display::initialize error 12289: Could not open the default X display.
[17210:17210:0528/203201.788134:ERROR:gl_surface_egl.cc(780)] EGL Driver message (Critical) eglInitialize: Could not open the default X display.
[17210:17210:0528/203201.788231:ERROR:gl_surface_egl.cc(1373)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[17210:17210:0528/203201.788307:ERROR:gl_ozone_egl.cc(20)] GLSurfaceEGL::InitializeOneOff failed.
[17210:17210:0528/203201.791952:ERROR:viz_main_impl.cc(160)] Exiting GPU process due to errors during initialization
[17309:17309:0528/203201.931090:ERROR:gpu_init.cc(440)] Passthrough is not supported, GL is swiftshader
[17309:17309:0528/203201.940283:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[17261:9:0528/203201.959537:ERROR:command_buffer_proxy_impl.cc(123)] ContextResult::kTransientFailure: Failed to send GpuChannelMsg_CreateCommandBuffer.
```

Current output of `google-chrome-dev-92.0.4515.20` (doesn't work at all):
```
[0528/203430.390931:ERROR:process_memory_range.cc(75)] read out of range
[...]
24502:24613:0528/203431.283696:ERROR:gpu_process_host.cc(995)] GPU process exited unexpectedly: exit_code=132
[0528/203431.322792:ERROR:process_memory_range.cc(75)] read out of range
[24502:24613:0528/203432.454317:ERROR:gpu_process_host.cc(995)] GPU process exited unexpectedly: exit_code=132
[0528/203432.471192:ERROR:process_memory_range.cc(75)] read out of range
[24502:24613:0528/203433.163303:ERROR:gpu_process_host.cc(995)] GPU process exited unexpectedly: exit_code=132
[0528/203433.174893:ERROR:process_memory_range.cc(75)] read out of range
[24502:24613:0528/203433.530700:ERROR:gpu_process_host.cc(995)] GPU process exited unexpectedly: exit_code=132
[0528/203433.542130:ERROR:process_memory_range.cc(75)] read out of range
[24502:24613:0528/203433.926908:ERROR:gpu_process_host.cc(995)] GPU process exited unexpectedly: exit_code=132
[0528/203433.938565:ERROR:process_memory_range.cc(75)] read out of range
[24502:24613:0528/203434.255325:ERROR:gpu_process_host.cc(995)] GPU process exited unexpectedly: exit_code=132
[25284:25284:0528/203434.342131:ERROR:gpu_init.cc(441)] Passthrough is not supported, GL is disabled
[25284:25284:0528/203434.342530:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
```
