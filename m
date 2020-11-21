From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Sat, 21 Nov 2020 10:41:58 +0000
Message-ID: <103049.c731561342@nixpkgs.nixlore.dev>
In-Reply-To: <103049@nixpkgs.nixlore.dev>
References: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049#issuecomment-731561342
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3. I used to get more output, but no, that's everything, verbatim what I get from launching yesterday.

Ok, strange. I just tried this again with 87.0.4280.66 and got the following output (in my case this looks as with previous versions that crashed though).

Console output (the 2nd time no browser window appeared anymore)
<pre>
[nix-shell:~/google-chrome]$ which google-chrome-stable
/nix/store/j3v003nw7mkhdzys4wih1zvw2lsvm8cq-google-chrome-87.0.4280.66/bin/google-chrome-stable

[nix-shell:~/google-chrome]$ google-chrome-stable --enable-features=UseOzonePlatform --ozone-platform=wayland
[11590:11590:1121/112700.004274:ERROR:angle_platform_impl.cc(43)] Display.cpp:805 (initialize): ANGLE Display::initialize error 12289: Could not open the default X display.
[11590:11590:1121/112700.006610:ERROR:gl_surface_egl.cc(773)] EGL Driver message (Critical) eglInitialize: Could not open the default X display.
[11590:11590:1121/112700.006695:ERROR:gl_surface_egl.cc(1322)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[11590:11590:1121/112700.006765:ERROR:angle_platform_impl.cc(43)] Display.cpp:805 (initialize): ANGLE Display::initialize error 12289: Could not open the default X display.
[11590:11590:1121/112700.006816:ERROR:gl_surface_egl.cc(773)] EGL Driver message (Critical) eglInitialize: Could not open the default X display.
[11590:11590:1121/112700.006857:ERROR:gl_surface_egl.cc(1322)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[11590:11590:1121/112700.006897:ERROR:gl_ozone_egl.cc(20)] GLSurfaceEGL::InitializeOneOff failed.
[11590:11590:1121/112700.020651:ERROR:viz_main_impl.cc(150)] Exiting GPU process due to errors during initialization
[11553:11644:1121/112700.206718:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[11553:11644:1121/112700.207054:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[11553:11644:1121/112700.207495:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[11617:11617:1121/112700.223179:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.

[nix-shell:~/google-chrome]$ google-chrome-stable --enable-features=UseOzonePlatform --ozone-platform=wayland
[12149:12238:1121/112716.787291:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[12149:12238:1121/112716.787625:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[12149:12238:1121/112716.789505:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[12187:12187:1121/112716.813280:ERROR:angle_platform_impl.cc(43)] Display.cpp:805 (initialize): ANGLE Display::initialize error 12289: Could not open the default X display.
[12187:12187:1121/112716.813602:ERROR:gl_surface_egl.cc(773)] EGL Driver message (Critical) eglInitialize: Could not open the default X display.
[12187:12187:1121/112716.813680:ERROR:gl_surface_egl.cc(1322)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[12187:12187:1121/112716.813814:ERROR:angle_platform_impl.cc(43)] Display.cpp:805 (initialize): ANGLE Display::initialize error 12289: Could not open the default X display.
[12187:12187:1121/112716.813881:ERROR:gl_surface_egl.cc(773)] EGL Driver message (Critical) eglInitialize: Could not open the default X display.
[12187:12187:1121/112716.813926:ERROR:gl_surface_egl.cc(1322)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[12187:12187:1121/112716.813970:ERROR:gl_ozone_egl.cc(20)] GLSurfaceEGL::InitializeOneOff failed.
[12187:12187:1121/112716.816327:ERROR:viz_main_impl.cc(150)] Exiting GPU process due to errors during initialization
[12260:12260:1121/112716.942338:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[12231:7:1121/112716.956130:ERROR:command_buffer_proxy_impl.cc(122)] ContextResult::kTransientFailure: Failed to send GpuChannelMsg_CreateCommandBuffer.
</pre>

> It very well could just be upstream, but I'm getting jealous of adhoc reports of those builds working on other distros. Unfortunately I don't have a lot of time/ideas.

You're right, I just tried the exact same version but with `chromium` instead of `google-chrome` and it works pretty flawlessly (videos don't play but the rest seems fine). So this issue only seems to affect Google Chrome. Also: With Chromium I don't get any of those error messages on the console that I get with Google Chrome (only the usual ones as in your initial post, not the ones related to ANGLE/EGL/X11).
