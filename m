From: "hftsai256" <hftsai256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 29 Jul 2025 03:04:12 +0000
Message-ID: <225743.c3130452683@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3130452683
X-GitHub-Login: hftsai256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I recently updated my flake to follow the latest nixpkgs-unstable, and then found that wireplumber is crashing because it cannot find IPA. Below is the error messages acquired from journalctl -ru wireplumber:

```
Jul 28 22:40:19 whiteforest systemd[3433]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jul 28 22:40:19 whiteforest systemd-coredump[3874]: [🡕] Process 3860 (wireplumber) of user 1000 dumped core.
Jul 28 22:40:20 whiteforest systemd[3433]: Failed to start Multimedia Service Session Manager.
Jul 28 22:40:20 whiteforest systemd[3433]: wireplumber.service: Failed with result 'core-dump'.
Jul 28 22:40:20 whiteforest systemd[3433]: wireplumber.service: Start request repeated too quickly.
Jul 28 22:40:20 whiteforest systemd[3433]: wireplumber.service: Scheduled restart job, restart counter is at 5.
Jul 28 22:40:20 whiteforest systemd[3433]: wireplumber.service: Failed with result 'core-dump'.
Jul 28 22:40:20 whiteforest systemd[3433]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jul 28 22:40:20 whiteforest systemd-coredump[3914]: [🡕] Process 3884 (wireplumber) of user 1000 dumped core.
...
Jul 28 22:40:20 whiteforest wireplumber[3884]: [0:00:36.576311486] [3912] ERROR IPAManager ipa_manager.h:47 Failed to load proxy
Jul 28 22:40:20 whiteforest wireplumber[3884]: [0:00:36.576306506] [3912] ERROR IPAProxy soft_ipa_proxy.cpp:52 Failed to get proxy worker path
Jul 28 22:40:20 whiteforest wireplumber[3884]: [0:00:36.576292997] [3912]  INFO IPAProxy ipa_proxy.cpp:226 libcamera is not installed. Loading proxy workers from '/nix/store/src/libcamera/proxy/worker'
Jul 28 22:40:20 whiteforest wireplumber[3884]: [0:00:36.575334791] [3912]  WARN CameraSensor camera_sensor_legacy.cpp:501 'ov01a10 18-0036': No sensor delays found in static properties. Assuming unverified def>
Jul 28 22:40:20 whiteforest wireplumber[3884]: [0:00:36.575324065] [3912]  WARN CameraSensorProperties camera_sensor_properties.cpp:465 Please consider updating the camera sensor properties database
Jul 28 22:40:20 whiteforest wireplumber[3884]: [0:00:36.575301976] [3912]  WARN CameraSensorProperties camera_sensor_properties.cpp:463 No static properties available for 'ov01a10'
Jul 28 22:40:20 whiteforest wireplumber[3884]: [0:00:36.559281127] [3884]  INFO Camera camera_manager.cpp:326 libcamera v0.5.1
Jul 28 22:40:20 whiteforest wireplumber[3884]: [0:00:36.559158171] [3884]  INFO IPAManager ipa_manager.cpp:137 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Jul 28 22:40:20 whiteforest systemd[3433]: Started Multimedia Service Session Manager.
```
