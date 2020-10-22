From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Thu, 22 Oct 2020 02:46:46 +0000
Message-ID: <99345.c714186302@nixpkgs.nixlore.dev>
In-Reply-To: <99345@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#issuecomment-714186302
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also update gst-python, notably

> - Python 2.x is no longer supported

Regarding hotdoc, we should remove docs:

> * API and plugin documentation are no longer built with `gtk_doc` . The `gtk_doc` documentation has been removed in favour of a [new unified documentation module](https://gitlab.freedesktop.org/gstreamer/gst-docs) built with `hotdoc` (also see "Documentation improvements" section below). Distributors should use the [documentation release tarball](https://gstreamer.freedesktop.org/data/src/gstreamer-docs/) instead of trying to package `hotdoc` and building the documentation from scratch.

Next

> * gst-plugins-bad now includes an internal copy of [libusrsctp](https://github.com/sctplab/usrsctp), as there are problems in `usrsctp` with global shared state, lack of API stability guarantees, and the absence of any kind of release process. We also can't rely on distros shipping a version with the fixes we need. Both firefox and Chrome bundle their own copies too. It is still possible to build against an external copy of `usrsctp` if so desired.

sctp is disabled so that does not affect us.

> * `nvcodec` no longer needs the NVIDIA NVDEC/NVENC SDKs available at build time, only at runtime. This allows distributions to ship this plugin by default and it will just start to work when the required run-time SDK libraries are installed by the user, without users needing to build and install the plugin from source.

We are disabling nvdec & nvenc at the moment; figuring out how to load them at runtime would be painful so let’s go on with it.

> * the `gst-editing-services` tarball is now named `gst-editing-services` for consistency (used to be `gstreamer-editing-services` ).

not packaged.

> * the `gst-validate` tarball has been superseded by the `gst-devtools` tarball for consistency with the git module name.

:heavy_check_mark:
