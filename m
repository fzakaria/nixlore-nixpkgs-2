From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Mon, 02 May 2022 22:26:18 +0000
Message-ID: <171274.c1115430928@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1115430928
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for exploring that rabbithole : )

> I am still not sure what part is supposed to generate Makefile targets for the cc files

blame gstreamermm for its' incomplete build files
(i guess) we need to run `${glibmm}/lib/glibmm-2.4/proc/gmmproc` manually, to generate allocator.cc etc

something like
```sh
(
cd gstreamer/src
find . -name '*.hg' | while read f
do
  n=$(basename $f .hg)
  echo n=$n
  /nix/store/641ml2qfdlmc9wb9njsi7q6lj74b06iq-perl-5.34.0-env/bin/perl \
    /nix/store/nqpai3kmxgxhw4jr57h7jcpr5853jxxl-glibmm-2.66.2/lib/glibmm-2.4/proc/gmmproc \
    $n . ../gstreamermm || break
done
) # cd gstreamer/src
```
but then i get
```
n=audiofilter
No conversion from const Gst::AudioInfo& to const GstAudioInfo* defined (line: 53, parameter name: info)
m4 failed with exit code 1.  Aborting...
```
> (i guess) we need to run `${glibmm}/lib/glibmm-2.4/proc/gmmproc` manually

nope
```Makefile:gmmproc
# gstreamer/src/Makefile
gmmproc       ?= $(PERL) -I"$(GMMPROC_DIR)/pm" -- "$(GMMPROC_DIR)/gmmproc"
```
