From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 15 Dec 2025 09:39:45 +0000
Message-ID: <225743.c3654686849@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3654686849
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build everything, just took a really long time.
However so far it isn't working for me, the camera just stays black in both Firefox and Chromium.

I have a Meteor Lake system (Dell Latitude 7450) so I set the `ipu6` like this

```
    ipu6 = {
      enable = true;
      platform = "ipu6epmtl";
    };
```

But then I get this message:

```
CamHAL[ERR] load_camera_hal_library, failed to open library: /nix/store/wq6vk3rhmvhf601pp3mi4kplq4r14v71-ipu6-camera-hal-unstable-2025-06-27/lib/libcamhal/plugins/ipu6epmtl.so, error: /nix/store/wq6vk3rhmvhf601pp3mi4kplq4r14v71-ipu6-camera-hal-unstable-2025-06-27/lib
```

I checked in that directory and there is only a `ipu6.so` file so I set my platform to:
```
platform = "ipu6";
```

The error above went away but it is still not working.

```
Dec 15 10:22:27 capricorn systemd[1]: Starting Streaming relay for v4l2loopback using GStreamer...
Dec 15 10:22:27 capricorn systemd[1]: Started Streaming relay for v4l2loopback using GStreamer.
Dec 15 10:23:05 capricorn v4l2-relayd[1638]: g_param_spec_enum: assertion 'g_enum_get_value (enum_class, default_value) != NULL' failed
Dec 15 10:23:05 capricorn v4l2-relayd[1638]: validate_pspec_to_install: assertion 'G_IS_PARAM_SPEC (pspec)' failed
Dec 15 10:23:05 capricorn v4l2-relayd[1638]: g_param_spec_ref_sink: assertion 'G_IS_PARAM_SPEC (pspec)' failed
Dec 15 10:23:05 capricorn v4l2-relayd[1638]: g_param_spec_unref: assertion 'G_IS_PARAM_SPEC (pspec)' failed
```
