From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Mon, 01 May 2023 08:27:03 +0000
Message-ID: <227914.c1529480513@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#issuecomment-1529480513
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     Is there a 1-pager that explains what the end state of bootstrap should look like for `nixpkgs` 

The end goal of `minimal-bootstrap` will be to provide a 1:1 replica of `bootstrap-tools` + `busybox` as is used by `stdenv` today. This will allow it to act as a drop-in substitute on platforms where we can support full source bootstrap, without needing to maintain a second implementation of `stdenv` bootstrap.

>     1. How many steps do we need to get `gcc-12` built?

As a roadmap I am drawing inspiration from the [live-bootstrap](https://github.com/fosslinux/live-bootstrap/blob/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/run.kaem) project and [guix's `commencement.scm`](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/commencement.scm?id=cf02a22cf2aea48648ffd42659b68ff0182408e6). However there might be some degree of deviation if it would suit reaching the above in a simpler or more idiomatic approach.

The immediate priority will be reaching `bash>=4` and `gcc (any)` as that will allow construction of a custom `stdenv`. From there we could potentially leverage much more of the `nixpkgs` infrastructure.

>     2. Is the result practical for tweaking and porting to other architectures and OSes?

The folks over at [bootstrappable.org](http://bootstrappable.org/) and `#bootstrappable` are working hard to port stage0, mes, and other parts of the build chain to other architectures! `arm` shouldn't be too hard to support and `risc-v` is reportedly being actively worked on, although I haven't experimented with this myself. There is also active work to run stage0 in non-linux environments, although I haven't heard if there's efforts towards macOS support yet.
 
>     3. Is it expected to be an experiment to tinker from time to time? Or it's expected to be the primary way to build `nixpkgs` "soon" (say, in a year).

I would say we can expect progress to be made quite rapidly. Both live-bootstrap and guix have paved the way with, and are sizeable resources to build upon while adapting for the nix flavor. I could easily see full source bootstrap for `i686-linux` in the next year if not sooner.

>     4. Do we expect (many) other upstream linux distributions to use it or will it always be a burden to maintain in 2-3 downstream distributions? Toolchains are not easy to maintain by a small group of people.

The `#bootstrappable` folks would have a much better answer for if any other distributions are actively working on full source bootstrap. I did hear that flatpak is now fully built from source by leveraging the output artifact from live-bootstrap.
