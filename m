From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sun, 08 Oct 2023 15:52:35 +0000
Message-ID: <257780.c1752091456@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#issuecomment-1752091456
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > `blender_3_3` doesn't pass render test,
> > > > @amarshall you wrote the unit test, I don't know much about command-line use in blender, do you think there's an argument change or something I've missed?
> > > 
> > > 
> > > Which error?
> > 
> > 
> > I forgot to include the log, sorry
> > ```
> > copying path '/nix/store/5g9nilk7v6lv4gipybskiv91q36k8ww9-libelf-0.8.13' from 'https://cache.nixos.org'...
> > copying path '/nix/store/nm7al9rc9a81q5y7p942xh96n2smbg1j-llvm-15.0.7-lib' from 'https://cache.nixos.org'...
> > copying path '/nix/store/qznjbcwwn39dnbd6rppr5gzsl2w916s3-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
> > copying path '/nix/store/ja4ax8704yaap28a9v0xqbpx2ag8sckc-mesa-23.1.7' from 'https://cache.nixos.org'...
> > copying path '/nix/store/2j7b1ngdvqd0bidb6bn9icskwm6sq63v-perl-5.38.0' from 'https://cache.nixos.org'...
> > copying path '/nix/store/lf9pzvvg1y6kl4w89fh9cs73in0l5d39-stdenv-linux' from 'https://cache.nixos.org'...
> > copying path '/nix/store/17zxjnpgh8327zyfvbznn7p9r3nnykal-lm-sensors-3.6.0' from 'https://cache.nixos.org'...
> > copying path '/nix/store/swmp8c9a8indr65dkdmxjc1f26lgib40-mesa-23.1.7-drivers' from 'https://cache.nixos.org'...
> > Rendering with BLENDER_EEVEE...
> > Blender 3.3.11
> > could not get a list of mounted file-systems
> > GHOST/Wayland: error: XDG_RUNTIME_DIR is invalid or not set in the environment.
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x33ef963]
> > /nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib/libwayland-client.so.0(+0xba1a) [0x7ffff7f21a1a]
> > /nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib/libwayland-client.so.0(wl_display_connect+0x2e7) [0x7ffff7f1dc07]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x1c5b35a]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x1c49aad]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x1c485d9]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0xb298f1]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0xb12e97]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0xc30eb5]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x1963e09]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x19647c5]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x1968797]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x196ad50]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x196bb69]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x586292]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x3307dde]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x534434]
> > /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libc.so.6(+0x23ace) [0x7fffe9e3dace]
> > /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libc.so.6(__libc_start_main+0x89) [0x7fffe9e3db89]
> > /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender() [0x583ae5]
> > Unable to open a display
> > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 19:     7 Aborted                 (core dumped) /nix/store/vmf7cqhrgk6fj2qdpjdx05szxkhpfx4a-blender-3.3.11/bin/blender --background -noaudio --factory-startup --python-exit-code 1 --python scene-config.py --engine "$engine" --render-output "$out/$engine" --render-frame 1
> > ```
> 
> Using the `--background` should not give errors about unable to open display. It should run headless. It looks like a upstream bug. You can use xvfb-run to workaround this.

Under linux, headless EEVEE support only began from 3.4.
 [commit](https://projects.blender.org/blender/blender/commit/3195a381200eb98e6add8b0504f701318186946d)
 [changelog](https://wiki.blender.org/wiki/Reference/Release_Notes/3.4/EEVEE)
 
 I could probably write an exception for 3.3. I wonder if it would be too much trouble for them to backport it....
