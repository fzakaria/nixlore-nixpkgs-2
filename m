From: "PixelyIon" <PixelyIon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages.{stable,beta,canary,dev}: Fix LLDB debugger
Date: Mon, 08 Feb 2021 01:14:49 +0000
Message-ID: <112349.c774808207@nixpkgs.nixlore.dev>
In-Reply-To: <112349@nixpkgs.nixlore.dev>
References: <112349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112349#issuecomment-774808207
X-GitHub-Login: PixelyIon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was initially thought to be an unrelated issue was caused by Nix, on debugging the following error would occur:
```bash
$ adb shell cat /data/local/tmp/lldb-server | run-as skyline.emu sh -c 'cat > /data/data/skyline.emu/lldb/bin/lldb-server && chmod 700 /data/data/skyline.emu/lldb/bin/lldb-server'
$ adb shell cat /data/local/tmp/start_lldb_server.sh | run-as application.package sh -c 'cat > /data/data/application.package/lldb/bin/start_lldb_server.sh && chmod 700 /data/data/application.package/lldb/bin/start_lldb_server.sh'
Starting LLDB server: /data/data/skyline.emu/lldb/bin/start_lldb_server.sh /data/data/skyline.emu/lldb unix-abstract /application.package-0 platform-1612742810312.sock "lldb process:gdb-remote packets"
failed to get reply to handshake packet
```
As it turns out, a script deployed to the device `${PACKAGE_ROOT}/bin/lldb/android/start_lldb_server.sh` was having it's shebang rewritten from `/system/bin/sh` to `/nix/store/dskh7v2h3ly3kdkfk3xmjlqql1zr0hnw-bash-4.4-p23/bin/sh`. This has been fixed by adding `dontPatchShebangs` to the derivation.

There are a few host bash scripts but they should be evaluated correctly due to Android Studio running in FSH, this has been verified for all instances of the scripts present in Android Studio at the moment. It should be additionally noted that Android Studio ships with few scripts that run on the host, it mainly retrieves scripts to run from the packages it downloads.
