From: "minorsecond" <minorsecond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Virtualbox
Date: Fri, 11 Aug 2023 19:53:17 +0000
Message-ID: <248548.c1675294004@nixpkgs.nixlore.dev>
In-Reply-To: <248548@nixpkgs.nixlore.dev>
References: <248548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248548#issuecomment-1675294004
X-GitHub-Login: minorsecond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried after switching to `unstable` and it compiled for longer and I got this error:
```
/build/VirtualBox-7.0.10/src/VBox/Devices/Network/slirp/libalias/alias.c: In function 'm_megapullup':
/build/VirtualBox-7.0.10/src/VBox/Devices/Network/slirp/libalias/alias.c:1757:1: internal compiler error: Illegal instruction
 1757 | }
      | ^
0x1a12bc7 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, __va_list_tag (*) [1], diagnostic_t)
        ???:0
0x1a13a17 internal_error(char const*, ...)
        ???:0
0xc3eebf crash_signal(int)
        ???:0
0xbe8b30 set_noop_p(rtx_def const*)
        ???:0
0xbb27d4 split_all_insns()
        ???:0
0xbb2838 (anonymous namespace)::pass_split_all_insns::execute(function*)
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
kmk: *** [/build/VirtualBox-7.0.10/kBuild/footer-pass2-compiling-targets.kmk:272: /build/VirtualBox-7.0.10/out/linux.amd64/release/obj/VBoxDD/Network/slirp/libalias/alias.o] Error 1
error: builder for '/nix/store/wcr8ikyqqw90inx4v7y8y08j6y9br3wy-virtualbox-7.0.10.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/5zlx46i962bpqha12hxkja4mzrr4d1zb-nixos-system-nixos-23.11pre512984.ce5e4a6ef2e5.drv' failed to build
```
