From: "sigboe" <sigboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 02 Jan 2026 20:19:07 +0000
Message-ID: <225743.c3706162096@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3706162096
X-GitHub-Login: sigboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kshen000 
> The image is still green tinted and grainy? I was hoping that we could have a clear image from the camera.
> 
> Which kernel version is in unstable channel now? 6.19? With 6.18.2 kernel, I had to do the kernel patch and chrome flag with pipewire enabled. libcamera 6 was not needed.

I am using `boot.kernelPackages = pkgs.linuxPackages_latest` which gave me 6.18.2 when doing `nix flake update` yesterday

I believe my only other changes to my flake affecting my webcam is what I wrote in my previous comment.

Have I done something wrong? I don't have a patched kernel, I don't have the `cam` command available. And when trying to execute `, cam -l` (which should be equivalent of `nix-shell -p libcamera --run "cam -l"`) it just complains libcamera is not installed. (see below)

I also see that camera_sensor_properties.cpp:538 (guessing this shows errors as good as this because of debug symbols), says that No static properties available for 'ov01a10', which I would hope I would either get from the firmware additions (see my previous comment) or the kernel module. Or maybe libcamera provides these? Or none has been added to the sensor properties database. Keep in mind this camera worked fine using the ipu6 module and a compatible kernel on nixos 24.05. But it wont work on newer kernels even newer lts. It also worked fine on Arch, but again, it was a battle every other kernel update, until it broke for the last time. I don't know if libcamera has all the camera sensor properties which was available using the old intel out of tree kernel module.

Any thoughts?

```
% , cam -l
[0:30:43.308402822] [38556]  INFO IPAManager ipa_manager.cpp:147 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
[0:30:43.308581035] [38556]  INFO Camera camera_manager.cpp:340 libcamera v0.6.0
[0:30:43.324847704] [38559]  WARN CameraSensorProperties camera_sensor_properties.cpp:538 No static properties available for 'ov01a10'
[0:30:43.324865104] [38559]  WARN CameraSensorProperties camera_sensor_properties.cpp:540 Please consider updating the camera sensor properties database
[0:30:43.324872512] [38559]  WARN CameraSensor camera_sensor_legacy.cpp:502 'ov01a10 15-0036': No sensor delays found in static properties. Assuming unverified defaults.
[0:30:43.326348864] [38559]  WARN IPAProxy ipa_proxy.cpp:192 Configuration file 'ov01a10.yaml' not found for IPA module 'simple', falling back to '/nix/store/9aq7v8h5wfk0jqdk0dl3xlgmfqmsjxia-libcamera-0.6.0/share/libcamera/ipa/simple/uncalibrated.yaml'
[0:30:43.326374906] [38559]  WARN IPASoft soft_simple.cpp:103 IPASoft: Failed to create camera sensor helper for ov01a10
[0:30:43.326524590] [38559]  INFO Camera camera_manager.cpp:223 Adding camera '\_SB_.PC00.LNK1' for pipeline handler simple
Available cameras:
1: Internal front camera (\_SB_.PC00.LNK1)
```
