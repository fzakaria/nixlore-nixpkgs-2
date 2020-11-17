From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk11: package is huger than expected
Date: Tue, 17 Nov 2020 10:54:02 +0000
Message-ID: <104038.c728850272@nixpkgs.nixlore.dev>
In-Reply-To: <104038@nixpkgs.nixlore.dev>
References: <104038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104038#issuecomment-728850272
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, stripping debug symbols saves quite a bit of space:

```
╭─[/tmp/jdmod]─joerg@eve
╰─ % file lib/server/libjvm.so
lib/server/libjvm.so: ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), dynamically linked, BuildID[sha1]=5132a4d129ff95c64d105d1d2b423f25835a33e1, with debug_info, not stripped

╭─[/tmp/jdmod]─joerg@eve
╰─ % wc -c lib/server/libjvm.so
257618392 lib/server/libjvm.so

╭─[/tmp/jdmod]─joerg@eve
╰─ % strip lib/server/libjvm.so

╭─[/tmp/jdmod]─joerg@eve
╰─ % wc -c lib/server/libjvm.so
18186944 lib/server/libjvm.so
```

How about unpacking, stripping and repacking the file in fixup phase?
