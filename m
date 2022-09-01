From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Thu, 01 Sep 2022 16:59:06 +0000
Message-ID: <189217.c1234544654@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1234544654
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried to addOpenGLRunpath all libs of gst_all_1.gst-plugins-bad, but there is no difference and LD_LIBRARY_PATH is still needed.

You need to do ~~`addOpenGLRunpath`~~ `autoAddOpenGLRunpathHook` so that the plugins reference system drivers, and add:
```
hardware.opengl.extraPackages = [ cudatoolkit ];
```
to your configuration.nix, so that the cuda libraries exist on the system path (e.g. `/run/opengl-driver/lib`)

related: https://github.com/NixOS/rfcs/pull/121
