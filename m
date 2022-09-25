From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chrome does not use hardware acceleration
Date: Sun, 25 Sep 2022 05:04:51 +0000
Message-ID: <192599.c1257121141@nixpkgs.nixlore.dev>
In-Reply-To: <192599@nixpkgs.nixlore.dev>
References: <192599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192599#issuecomment-1257121141
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zendo that does not work because i don't use wayland.

```
[davidak@gaming:~]$ google-chrome-stable --process-per-site
[852646:852646:0925/065657.787716:ERROR:wayland_connection.cc(215)] Failed to connect to Wayland display
[852646:852646:0925/065657.787741:ERROR:ozone_platform_wayland.cc(220)] Failed to initialize Wayland platform
[852646:852646:0925/065657.787744:ERROR:env.cc(255)] The platform failed to initialize.  Exiting.
```

and also when removing the first argument and adding some more i found at https://wiki.archlinux.org/title/Chromium#Force_GPU_acceleration it does not work

```
    (google-chrome.override {
      commandLineArgs = [
        "--enable-features=VaapiVideoDecoder"
        "--use-gl=egl"
        "--ignore-gpu-blocklist"
        "--enable-gpu-rasterization"
        "--enable-zero-copy"
      ];
    })
```

here are some errors i get in terminal

```
[853172:853172:0925/065757.450955:ERROR:gpu_init.cc(486)] Passthrough is not supported, GL is egl, ANGLE is 
Error in cpuinfo: failed to parse processor information from /proc/cpuinfo
[853172:853252:0925/065817.516612:ERROR:platform_shared_memory_region_posix.cc(47)] Descriptor access mode (0) differs from expected (2)
[0925/065817.535506:ERROR:process_memory_range.cc(75)] read out of range
[854055:1:0925/065820.955719:ERROR:command_buffer_proxy_impl.cc(128)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
[854855:1:0925/065820.956200:ERROR:command_buffer_proxy_impl.cc(325)] GPU state invalid after WaitForGetOffsetInRange.
[853128:853128:0925/065821.216586:ERROR:gpu_process_host.cc(965)] GPU process exited unexpectedly: exit_code=133
Fontconfig error: Cannot load default config file: No such file: (null)
[856674:856674:0925/065833.248438:ERROR:shared_image_factory.cc(795)] CreateSharedImage: could not create backing.
[857016:1:0925/065833.248474:ERROR:command_buffer_proxy_impl.cc(128)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
[856674:856674:0925/065833.248499:ERROR:shared_image_stub.cc(159)] SharedImageStub: Unable to create shared image
[856674:856674:0100/000000.702865:ERROR:raster_decoder.cc(1651)] Error: 1 for Command Noop
[856674:856674:0100/000000.703051:ERROR:gles2_cmd_decoder.cc(6002)] Error: 4 for Command SetBucketData
[853128:853128:0925/065842.390020:ERROR:page_load_metrics_update_dispatcher.cc(162)] Invalid first_paint 41.959 s for first_image_paint 33.274 s
```

these repeat many times...
