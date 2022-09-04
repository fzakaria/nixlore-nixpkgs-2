From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Sun, 04 Sep 2022 15:10:12 +0000
Message-ID: <189217.c1236361408@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1236361408
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela while reviewing the DL_DEBUG output, I noticed that the runpath is different every time a module is being loaded. I suspect that the runpath is actually coming from the `libgstXXXX.so` file and we're just running into a runtime limitation of `libdl`.

As a test, this is `libgstopenaptx` loading `libfreeaptx`:

>     131713:	find library=libfreeaptx.so.0 [0]; searching
>     131713:	 search path=/nix/store/nw3xfg5xsklpnnwkk08cyck829dlnpyv-glib-2.72.3/lib:/nix/store/283k5cck45kxvird9bak5lxr2iqg9rpb-gstreamer-1.20.3/lib:/nix/store/bisx9c9h9pzplbi94xck05qlkdamxy3c-gst-plugins-base-1.20.3/lib:/nix/store/8bxcpgjj3ivjvz82r1igir5gnw0w9zgi-libfreeaptx-0.1.1/lib/glibc-hwcaps/x86-64-v2:/nix/store/8bxcpgjj3ivjvz82r1igir5gnw0w9zgi-libfreeaptx-0.1.1/lib/tls/x86_64/x86_64:/nix/store/8bxcpgjj3ivjvz82r1igir5gnw0w9zgi-libfreeaptx-0.1.1/lib/tls/x86_64:/nix/store/8bxcpgjj3ivjvz82r1igir5gnw0w9zgi-libfreeaptx-0.1.1/lib/tls/x86_64:/nix/store/8bxcpgjj3ivjvz82r1igir5gnw0w9zgi-libfreeaptx-0.1.1/lib/tls:/nix/store/8bxcpgjj3ivjvz82r1igir5gnw0w9zgi-libfreeaptx-0.1.1/lib/x86_64/x86_64:/nix/store/8bxcpgjj3ivjvz82r1igir5gnw0w9zgi-libfreeaptx-0.1.1/lib/x86_64:/nix/store/8bxcpgjj3ivjvz82r1igir5gnw0w9zgi-libfreeaptx-0.1.1/lib/x86_64:/nix/store/8bxcpgjj3ivjvz82r1igir5gnw0w9zgi-libfreeaptx-0.1.1/lib		(RUNPATH from file /nix/store/283k5cck45kxvird9bak5lxr2iqg9rpb-gstreamer-1.20.3/libexec/gstreamer-1.0/gst-plugin-scanner)

And this is the rpath of `lib/gstreamer-1.0/libgstopenaptx.so`:
`/nix/store/nw3xfg5xsklpnnwkk08cyck829dlnpyv-glib-2.72.3/lib:/nix/store/283k5cck45kxvird9bak5lxr2iqg9rpb-gstreamer-1.20.3/lib:/nix/store/bisx9c9h9pzplbi94xck05qlkdamxy3c-gst-plugins-base-1.20.3/lib:/nix/store/8bxcpgjj3ivjvz82r1igir5gnw0w9zgi-libfreeaptx-0.1.1/lib:/nix/store/fz54faknl123dimzz6jsppw193lx2mip-glibc-2.35-163/lib`

This leads me to believe that it might be fixable by changing the rpath of `libgstnvcodec`.
