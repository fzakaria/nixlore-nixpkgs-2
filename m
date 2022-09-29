From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Thu, 29 Sep 2022 12:56:11 +0000
Message-ID: <189028.c1262238668@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1262238668
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't find any of this mandatory, but if it makes sense for you, I meant something like:

```diff
diff --git a/pynvml.py b/pynvml.py
index 9e094c6..727716b 100644
--- a/pynvml.py
+++ b/pynvml.py
@@ -1676,7 +1676,11 @@ def _LoadNvmlLibrary():
                             nvmlLib = CDLL(os.path.join(os.getenv("ProgramFiles", "C:/Program Files"), "NVIDIA Corporation/NVSMI/nvml.dll"))
                     else:
                         # assume linux
-                        nvmlLib = CDLL("libnvidia-ml.so.1")
+                        try:
+                            nvmlLib = CDLL("libnvidia-ml.so.1")
+                        except OSError:
+                            # Assume NixOS
+                            nvmlLib = CDLL("/run/opengl-driver/lib/libnvidia-ml.so.1")
                 except OSError as ose:
                     _nvmlCheckReturn(NVML_ERROR_LIBRARY_NOT_FOUND)
                 if (nvmlLib == None):
```


I would, maybe, define this patch in Nix (via `writeText`?), and use the `addOpenGLRunpath.driverLink` value instead of `/run/opengl-driver/...` because there's an intent to rename the "opengl-driver" eventually.

Maybe it would be even simpler to substitute `/run/opengl-driver/lib` with `driverLink` after the patch phase (the substitute would require a comment explaining that it's there in case of a rename, and the CDLL line in the diff would require a comment that this gets substituted later)
