From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 25 Jan 2023 16:36:16 +0000
Message-ID: <201562.c1403899295@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1403899295
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hm, what kind of consequences does this have in terms of usability of this package or what kind of system libraries does that use when it does not use the nixpkgs' ones? If those are not dealbreaker to use this piece of software, I would argue this is completely fine, we can always revisit the package once they have the feature.
> 
> Does this output help?
> 
> ```
> $ ldd /nix/store/*-osquery-5.5.1/bin/osqueryd
> 	linux-vdso.so.1 (0x00007ffe7abeb000)
> 	libdl.so.2 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libdl.so.2 (0x00007f21ca21d000)
> 	libresolv.so.2 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libresolv.so.2 (0x00007f21c67ee000)
> 	libc++abi.so.1 => /nix/store/ysdnffrxng8rwjiww6l906qf3zl0xdms-libcxxabi-11.1.0/lib/libc++abi.so.1 (0x00007f21c67b4000)
> 	librt.so.1 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/librt.so.1 (0x00007f21ca218000)
> 	libm.so.6 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libm.so.6 (0x00007f21c66d4000)
> 	libc++.so.1 => /nix/store/wwwrqslrpnlbffb09hfrg7rh78bz0fpv-libcxx-11.1.0/lib/libc++.so.1 (0x00007f21c65fb000)
> 	libunwind.so.1 => /nix/store/rqgw13qdxx1540jccv7cyvn01mr96rvk-libunwind-11.1.0/lib/libunwind.so.1 (0x00007f21c65e4000)
> 	libpthread.so.0 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libpthread.so.0 (0x00007f21ca211000)
> 	libc.so.6 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6 (0x00007f21c6200000)
> 	/nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/ld-linux-x86-64.so.2 => /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib64/ld-linux-x86-64.so.2 (0x00007f21ca224000)
> 	libgcc_s.so.1 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libgcc_s.so.1 (0x00007f21c65ca000)
> 	libatomic.so.1 => /nix/store/mdck89nsfisflwjv6xv8ydj7dj0sj2pn-gcc-11.3.0-lib/lib/libatomic.so.1 (0x00007f21c65bf000)
> ```

Everything seems linked to the nixpkgs libraries. :)
