From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Mon, 05 Sep 2022 12:48:25 +0000
Message-ID: <189217.c1236971709@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1236971709
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the problem is an incompatibility caused by `libdl` wrappers.

As an example, this is what happens for `libgstopenaptx`
* `gst-plugin-scanner` tells `gmodule.so` to load `<gst-plugins-base>/lib/libgstopenapt.so`. Since it dynamically discovers the path by scanning `GST_PLUGIN_SYSTEM_PATH_1_0` it does not need to look for the library
* `gmodule.so` calls `dlopen` on the absolute path provided, dlopen loads the library and uses the `RUNPATH` of `libgstopenapt.so` to load its declared dynamic dependencies.

Where this goes wrong is how `libgstnvcodec` loads its dependencies:
* `gst-plugin-scanner` tells `gmodule.so` to load `<gst-plugins-bas>/lib/libgstnvcodec.so`. Same as above
* `gmodule.so` calls `dlopen` same as above.
  * As part of its initialization, `libgstnvcodec.so` tells `gmodule.so` to load `libcuda.so`.
  * `gmodule.so` calls `dlopen` with the relative path `libcuda.so`. Since `dlopen` uses the runpath of its caller this results in a useless `RUNPATH` and a failure to load the library. If `libgstnvcodec` called `dlopen` directly this wouldn't be an issue.

The end result is that `nvcodec` tries to use `gmodule` like `dlopen`, but this results in an empty `RUNPATH` and a failure to find any library that hasn't already been loaded by another module beforehand. (This is why `libcuda` would always be found on my machine)

Here is a patch that changes the relative lookups into fixed ones, but this will break non-nixos gstreamer users:
https://github.com/NixOS/nixpkgs/compare/master...Kiskae:nixpkgs:gst-plugins-fix

A better solution might be to attempt to load `<driverLink>/lib/library.so` first, and falling back to loading `library.so` if that fails.
