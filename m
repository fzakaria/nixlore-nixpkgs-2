From: "bclement-ocp" <bclement-ocp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 26 Apr 2023 14:21:48 +0000
Message-ID: <225743.c1523508154@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1523508154
X-GitHub-Login: bclement-ocp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Reporting (partial) success

 - Device: `Lenovo X1 Carbon Gen 10 21CBCTO1WW`
 - `uname -a`: `Linux <redacted> 6.2.12 #1-NixOS SMP PREEMPT_DYNAMIC Thu Apr 20 10:37:00 UTC 2023 x86_64 GNU/Linux`
 - `nixos-version`: `23.05pre477241.c8018361fa1 (Stoat)`

Success is only partial in that the webcam doesn't work in Cheese ("There was an error playing video from the webcam") for some reason. It does work in Firefox (which is the only one I care about, really) and Webcamoid.

I have used the following options:
```
  hardware.ipu6.enable = true;
  hardware.ipu6.platform = "ipu6ep";
```
Note: using kernel 6.3 fails due to the driver using APIs removed in torvalds/linux@3dbdd92014a410778de8406e9e3253e353f51c2b so I am stuck on 6.2 for now.

Edit: the camera exists but the output is completely black on kernel 6.1 (current default for nixos-unstable).
