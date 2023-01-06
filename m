From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: add darwin support
Date: Fri, 06 Jan 2023 18:45:10 +0000
Message-ID: <209224.c1374000011@nixpkgs.nixlore.dev>
In-Reply-To: <209224@nixpkgs.nixlore.dev>
References: <209224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209224#issuecomment-1374000011
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi The library is in C++.

However, Clang 11 throws an ICE, and I see no way to solve this without switching to a newer version of Clang:
```
[ 59%] Building CXX object CMakeFiles/torrent-rasterbar.dir/src/torrent_handle.cpp.o
fatal error: error in backend: failed to perform tail call elimination on a call site marked musttail
PLEASE submit a bug report to https://bugs.llvm.org/ and include the crash backtrace, preprocessed source, and associated run script.
Stack dump:
0.      Program arguments: /nix/store/b6y2prxms56m2kzssqdkcgxxrf83yx4d-clang-11.1.0/bin/clang++ @/dev/fd/63 
1.      <eof> parser at end of file
2.      Code generation
3.      Running pass 'Function Pass Manager' on module '/tmp/nix-build-libtorrent-rasterbar-2.0.8.drv-0/source/src/peer_connection.cpp'.
4.      Running pass 'AArch64 Instruction Selection' on function '@_ZThn128_NK10libtorrent15peer_connection8peer_logENS_14peer_log_alert11direction_tEPKcS4_z'
...
```
