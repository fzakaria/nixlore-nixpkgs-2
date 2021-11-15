From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Mon, 15 Nov 2021 00:11:50 +0000
Message-ID: <144010.c968397446@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#issuecomment-968397446
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to compile NFD, but I noticed that it's trying to load a config file from inside its store path:
```
NFD version 0.7.1 starting
Built with GNU C++ version 10.3.0, with GNU libstdc++ version 20210408, with Boost version 1.69.0, with libpcap version 1.10.1 (with TPACKET_V3), with WebSocket++ version 0.8.1, with ndn-cxx version 0.7.1
1636934920.642393 FATAL: [nfd.Main] ../daemon/common/config-file.cpp(88): Throw in function parse
Dynamic exception type: boost::exception_detail::clone_impl<boost::exception_detail::error_info_injector<nfd::ConfigFile::Error> >
std::exception::what: Failed to read configuration file /nix/store/yam2j6k12f3z9qzbj9c17dxbqrpbsdhw-nfd-0.7.1/etc/ndn/nfd.conf
===== Stacktrace =====
 0# 0x0000000000451832 in results/nfd/bin/nfd
 1# 0x0000000000582481 in results/nfd/bin/nfd
 2# 0x00000000005833BC in results/nfd/bin/nfd
 3# 0x0000000000480A4C in results/nfd/bin/nfd
 4# __libc_start_main in /nix/store/2zchy9mdx3kk166i98cx5sriq2c1bdsn-glibc-2.33-55/lib/libc.so.6
 5# 0x0000000000497D2A in results/nfd/bin/nfd
======================
```
Is it possible to configure it so that the default config file location is `/etc/ndn/nfd.conf`?

Edit, I think you can do this by configuring with `--sysconfdir=/etc`
