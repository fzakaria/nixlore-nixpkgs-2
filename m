From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/binfmt: fix extension for Windows binaries
Date: Thu, 09 Mar 2023 06:07:23 +0000
Message-ID: <220278.c1461340617@nixpkgs.nixlore.dev>
In-Reply-To: <220278@nixpkgs.nixlore.dev>
References: <220278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220278#issuecomment-1461340617
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binfmt entries for windows were introduced in spring of 2019 with commit 153598ebb02adaa690cb7ee67475ce07b0edd138, and to the best of my understanding from perusing kernel binfmt-misc change history, they never worked.

Current:
```
% cat /etc/binfmt.d/nixos.conf
:x86_64-windows:E::.exe::/run/binfmt/x86_64-windows:
                   ^__ unwanted '.'
                   
% cat /proc/sys/fs/binfmt_misc/x86_64-windows
enabled
interpreter /run/binfmt/x86_64-windows
flags:
extension ..exe
          ^__ unwanted '.'
% ~/bin/test.exe
zsh: exec format error: /home/bdd/bin/test.exe
```

Post patch:
```
% ~/bin/test.exe
0044:err:vulkan:get_vulkan_driver Wine was built without Vulkan support.
0088:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
0088:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
0088:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
0088:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
0024:fixme:process:SetProcessPriorityBoost (FFFFFFFFFFFFFFFF,1): stub
0024:fixme:powrprof:PowerRegisterSuspendResumeNotification (0x00000002,000000000021FCF0,000000000021FCD8) stub!
Hello, World!

% cat /etc/binfmt.d/nixos.conf
:x86_64-windows:E::exe::/run/binfmt/x86_64-windows:

% cat /proc/sys/fs/binfmt_misc/x86_64-windows
enabled
interpreter /run/binfmt/x86_64-windows
flags:
extension .exe
```
