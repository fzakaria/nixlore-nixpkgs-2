From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Fri, 07 Apr 2023 13:18:45 +0000
Message-ID: <224332.c1500282792@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-1500282792
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `NVD_LOG=1` you get more information about the failure

Gotcha:
```console
╰─λ nvidia-offload vainfo --display drm --device /dev/dri/renderD128
Trying display: drm
      2439.282152225 [92926-92926] ../src/vabackend.c:2165       __vaDriverInit_1_0 Initialising NVIDIA VA-API Driver: 31
      2439.282164831 [92926-92926] ../src/vabackend.c:2174       __vaDriverInit_1_0 Now have 0 (0 max) instances
      2439.282167922 [92926-92926] ../src/vabackend.c:2200       __vaDriverInit_1_0 Selecting Direct backend
      2439.288609798 [92926-92926] ../src/direct/nv-driver.c: 217            init_nvdriver Initing nvdriver...
      2439.288622659 [92926-92926] ../src/direct/nv-driver.c: 222            init_nvdriver Got dev info: 100 1 2 6
      2439.292780746 [92926-92926] ../src/direct/nv-driver.c: 283            init_nvdriver NVIDIA kernel driver version: 530.41.03
vainfo: VA-API version: 1.17 (libva 2.17.1)
vainfo: Driver version: VA-API NVDEC driver [direct backend]
vainfo: Supported profile and entrypoints
      VAProfileMPEG2Simple            :	VAEntrypointVLD
      VAProfileMPEG2Main              :	VAEntrypointVLD
      VAProfileVC1Simple              :	VAEntrypointVLD
      VAProfileVC1Main                :	VAEntrypointVLD
      VAProfileVC1Advanced            :	VAEntrypointVLD
      VAProfileH264Main               :	VAEntrypointVLD
      VAProfileH264High               :	VAEntrypointVLD
      VAProfileH264ConstrainedBaseline:	VAEntrypointVLD
      VAProfileHEVCMain               :	VAEntrypointVLD
      VAProfileVP8Version0_3          :	VAEntrypointVLD
      VAProfileVP9Profile0            :	VAEntrypointVLD
      VAProfileAV1Profile0            :	VAEntrypointVLD
      VAProfileHEVCMain10             :	VAEntrypointVLD
      VAProfileHEVCMain12             :	VAEntrypointVLD
      VAProfileVP9Profile2            :	VAEntrypointVLD
      VAProfileHEVCMain444            :	VAEntrypointVLD
      2439.557022732 [92926-92926] ../src/vabackend.c:2075              nvTerminate Terminating 0x146f8e0
      2439.557787202 [92926-92926] ../src/vabackend.c:2089              nvTerminate Now have 0 (0 max) instances
```

And EGL too: `__vaDriverInit_1_0 Selecting EGL backend`

I wonder why it changed that I now have to expect the device. But I can confirm that this is not breaking MPV's vaapi-copy. And it leaves something different for @GrabbenD to test.

Also, @GrabbenD you won't want: `[ vaapiVdpau libvdpau-va-gl nvidia-vaapi-driver ]`, only the last one is enough nowadays (as long as your GPU supports nvenc/nvdec). And this last one is automatically enabled if you have `services.xserver.videoDrivers = [ "nvidia" ]`.

For MPV testing: `NVD_BACKEND=direct LIBVA_DRIVER_NAME='nvidia' mpv --vo=gpu --gpu-api=opengl --gpu-context=wayland --hwdec=vaapi-copy ~/Videos/HeyYa-Astrophysics.mp4` (not sure how to test with EGL, `waylandvk` seems to fail)
