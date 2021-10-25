From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 20.34.17727 -> 21.42.21270
Date: Mon, 25 Oct 2021 22:51:21 +0000
Message-ID: <142688.c951393495@nixpkgs.nixlore.dev>
In-Reply-To: <142688@nixpkgs.nixlore.dev>
References: <142688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142688#issuecomment-951393495
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek

I'm not sure what the best way is. But I currently run it by adding `intel-compute-runtime` to `hardware.opengl.extraPackages` like this:

```
hardware.opengl.extraPackages = with pkgs; [
    ...
    intel-compute-runtime
];
```

To verify it works rebuild your system and run: `OCL_ICD_VENDORS=/run/opengl-driver/etc/OpenCL/vendors clinfo`. This should return the integrated Intel GPU as an opencl device.
