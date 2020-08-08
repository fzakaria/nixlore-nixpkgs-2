From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-greeter coredump due to GLX on Laptop with Optimus sync
Date: Sat, 08 Aug 2020 20:22:06 +0000
Message-ID: <94767.c670970111@nixpkgs.nixlore.dev>
In-Reply-To: <94767@nixpkgs.nixlore.dev>
References: <94767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94767#issuecomment-670970111
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue resolved.  I do need Optimus mode to get both HDMI and miniDisplay output to external monitors at the same time.  My confusion here was the number of tuning parameters available and the different ways it fails if the selected options aren't compatible.  Also, I didn't realize that for Optimus mode, only Nvidia driver is required.  To summarize:

The following combinations failed to achieve video output to the laptop LCD and all external output ports:

1) Intel only, optimus off (doesn't output to mDP)
  * `services.xserver.videoDrivers = [ "intel" ];`

2) Nvidia only, optimus off (doesn't output to mDP)
  * `services.xserver.videoDrivers = [ "modesetting" "nvidia" ];`
  * This options requires the "modesetting" driver or there is no video output at all

3) Intel + Nvidia, optimus on or off, modesetting on or off (no video output)
  * `services.xserver.videoDrivers = [ "intel" "nvidia" ]; # or [ "modesetting" "intel" "nvidia" ]`
  * With or without optimus_prime attrs shown above

4) Nvidia, modesetting on, optimus on (no video output)
  * `services.xserver.videoDrivers = [ "modesetting" "nvidia" ];`
  * With optimus_prime attrs shown above

I think when initially trying to resolve this, I tested all the above combinations, believing I had exhausted the test possibilities, but in fact, I just needed to remove the "modesetting" driver from option (4) and my issue is resolved.  I had left that "modesetting" driver option enabled when initially testing (4) because I found it was required to work with just the nvidia driver in (2) when Optimus was off, so it stood to reason it was required when Optimus was on too.  Now I get full output to all external display ports now and no obvious video driver problems.  Working config is simply:

```
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.optimus_prime = {
    enable = true;
    nvidiaBusId = "PCI:1:0:0";
    intelBusId = "PCI:0:2:0";
  };
```
