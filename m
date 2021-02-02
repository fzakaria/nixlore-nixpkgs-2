From: "timothee-haudebourg" <timothee-haudebourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Tue, 02 Feb 2021 23:40:45 +0000
Message-ID: <94032.c772091595@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-772091595
X-GitHub-Login: timothee-haudebourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm able to start `resolve`, but it crashes right away:
```
ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
PnlMsgActionStringAdapter Already in Table: Code= 615e, Mode=  0, Level=  0, CmdKey= -1, Option= 0
log4cxx: No appender could be found for logger (BtCommon).
log4cxx: Please initialize the log4cxx system properly.
16.2.4 (#016) Linux/Clang
Main thread starts: FA63A5C0
resolve: AppConfig.cpp:180: void AppConfig::LoadAllSiteInfo(): Assertion `m_SiteEnabledIdx > 0' failed.


==========[CRASH DUMP]==========
Please send this to support:

#TIME Wed Feb  3 00:38:42 2021 - Uptime 00:00:00 (hh:mm:ss)
#PROGRAM_NAME DaVinci Resolve v16.2.4.016 (Linux/Clang)

DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x54c7689]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f8be43]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libpthread.so.0(+0x12ee0) [0x7f14fe0a3ee0]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(gsignal+0xca) [0x7f14fb95f08a]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(abort+0x114) [0x7f14fb949528]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(+0x2240f) [0x7f14fb94940f]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(+0x30a02) [0x7f14fb957a02]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f75f47]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f7451f]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f73dc8]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x2b03fe0]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x24c7a69]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x24c796e]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f89fcd]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f6fbad]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(__libc_start_main+0xed) [0x7f14fb94ac7d]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f6ee0d]
Signal Number = 6

================================
resolve: AppConfig.cpp:180: void AppConfig::LoadAllSiteInfo(): Assertion `m_SiteEnabledIdx > 0' failed.


==========[CRASH DUMP]==========
Please send this to support:

#TIME Wed Feb  3 00:38:42 2021 - Uptime 00:00:00 (hh:mm:ss)
#PROGRAM_NAME DaVinci Resolve v16.2.4.016 (Linux/Clang)

DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x54c7689]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f8be43]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libpthread.so.0(+0x12ee0) [0x7f14fe0a3ee0]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(gsignal+0xca) [0x7f14fb95f08a]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(abort+0x114) [0x7f14fb949528]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(+0x2240f) [0x7f14fb94940f]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(+0x30a02) [0x7f14fb957a02]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f75f47]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f7451f]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f73dc8]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1fadc1e]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f8c08e]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libpthread.so.0(+0x12ee0) [0x7f14fe0a3ee0]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(gsignal+0xca) [0x7f14fb95f08a]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(abort+0x114) [0x7f14fb949528]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(+0x2240f) [0x7f14fb94940f]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(+0x30a02) [0x7f14fb957a02]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f75f47]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f7451f]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f73dc8]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x2b03fe0]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x24c7a69]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x24c796e]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f89fcd]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f6fbad]
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6(__libc_start_main+0xed) [0x7f14fb94ac7d]
DaVinci_Resolve_16.2.4_Linux/opt/bin/resolve() [0x1f6ee0d]
Signal Number = 6
```
