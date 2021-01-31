From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 31 Jan 2021 18:05:32 +0000
Message-ID: <100655.c770423513@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770423513
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently, pressure-vessel calls x86_64 capsule-capture-libs instead of i386, which results in an ABI mismatch.

pressure-vessel does the entire driver-capturing phase twice: once for 64-bit with `x86_64-linux-gnu-capsule-capture-libs`, and once for 32-bit with `i386-linux-gnu-capsule-capture-libs`.

If a Vulkan ICD file is equally valid for both word sizes, like the NVIDIA proprietary driver's `nvidia_icd.json` with `"library_path": "libGLX_nvidia.so.0"` (this is true in Debian, it might not be the case in all distros), then we will try to capture that ICD twice, and end up with one instance of it per word size.

If a Vulkan ICD file is only valid for one word size, like Mesa's `intel_icd.i686.json` and `intel_icd.x86_64.json` with absolute paths to the corresponding word size of the library (again, this is true in Debian but maybe not in all distros), then we can't know that just by looking at it: we have to try it. So, we just try it, once for each word size. One of those attempts will succeed, and we get an instance of that ICD for that word size. The other attempt will fail because the library is for the wrong ABI, and we ignore the failure. This isn't a bug: it's the same thing the real Vulkan loader does when it loads these ICDs.

Both of those setups are equally valid ways to write a Vulkan driver. If the JSON would have the same bytes in it for both word sizes, as in NVIDIA setups on Debian, you only need one JSON manifest file and it works both ways. Duplicating that JSON file under a different name for each word size would actually be a bug: it could result in the same GPU being listed twice.

If the JSON would be different because it contains absolute paths, as in Mesa on Debian, then you need two manifest files, only one of which will work per word size of Vulkan consumer (i.e. game). Only having one JSON file would be a bug, in this case.

Either way, if you have both 64- and 32-bit ICDs that would work without pressure-vessel, you end up with both those ICDs in the container. It works on at least Debian and Arch.
