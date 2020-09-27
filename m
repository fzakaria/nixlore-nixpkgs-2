From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.3.0 -> 6.6.0
Date: Sun, 27 Sep 2020 15:17:54 +0000
Message-ID: <98937.c699648300@nixpkgs.nixlore.dev>
In-Reply-To: <98937@nixpkgs.nixlore.dev>
References: <98937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98937#issuecomment-699648300
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on darwin when build in a sandbox:
```
nix-build -A libvirt --option sandbox true
...
rpcgen: rpcgen: $RPCGEN_CPP: /usr/bin/clang-cpp$RPCGEN_CPP: /usr/bin/clang-cpp: rpcgen: : No such file or directory
No such file or directory
rpcgen: $RPCGEN_CPP: /usr/bin/clang-cpprpcgen: : No such file or directory
$RPCGEN_CPP: /usr/bin/clang-cpp: $RPCGEN_CPP: /usr/bin/clang-cppNo such file or directory
: No such file or directory
...
  CC       logging/virtlogd-log_daemon.o
In file included from ../../src/logging/log_daemon.c:32:
In file included from ../../src/admin/admin_server_dispatch.h:23:
In file included from ../../src/rpc/virnetserverprogram.h:24:
../../src/rpc/virnetmessage.h:41:5: error: must use 'struct' tag to refer to type 'virNetMessageHeader'
    virNetMessageHeader header;
    ^
    struct
../../src/rpc/virnetmessage.h:41:25: error: field has incomplete type 'struct virNetMessageHeader'
    virNetMessageHeader header;
                        ^
../../src/rpc/virnetmessage.h:25:16: note: forward declaration of 'struct virNetMessageHeader'
typedef struct virNetMessageHeader *virNetMessageHeaderPtr;
               ^
../../src/logging/log_daemon.c:916:47: error: use of undeclared identifier 'VIR_LOG_MANAGER_PROTOCOL_PROGRAM'
    if (!(logProgram = virNetServerProgramNew(VIR_LOG_MANAGER_PROTOCOL_PROGRAM,
                                              ^
../../src/logging/log_daemon.c:917:47: error: use of undeclared identifier 'VIR_LOG_MANAGER_PROTOCOL_PROGRAM_VERSION'
                                              VIR_LOG_MANAGER_PROTOCOL_PROGRAM_VERSION,
                                              ^
../../src/logging/log_daemon.c:929:53: error: use of undeclared identifier 'ADMIN_PROGRAM'
        if (!(adminProgram = virNetServerProgramNew(ADMIN_PROGRAM,
                                                    ^
../../src/logging/log_daemon.c:930:53: error: use of undeclared identifier 'ADMIN_PROTOCOL_VERSION'
                                                    ADMIN_PROTOCOL_VERSION,
                                                    ^
6 errors generated.
```

I suspect it succeeds outside the sandbox since I have Xcode installed. I'll figure out which dependency to add to make it succeed inside the sandbox.
