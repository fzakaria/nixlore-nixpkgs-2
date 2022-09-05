From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtail: init at 4.0.0
Date: Mon, 05 Sep 2022 10:52:21 +0000
Message-ID: <164152.c1236843178@nixpkgs.nixlore.dev>
In-Reply-To: <164152@nixpkgs.nixlore.dev>
References: <164152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164152#issuecomment-1236843178
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny 
Well there are some problems with the unit tests:
```
error: build of '/nix/store/rjlyyi2rxliz6kz316mnnanvxdhk6vp6-dtail-4.0.0.drv' on 'ssh://builder' failed: builder for '/nix/store/rjlyyi2rxliz6kz316mnnanvxdhk6vp6-dtail-4.0.0.drv' failed with exit code 1
error: builder for '/nix/store/rjlyyi2rxliz6kz316mnnanvxdhk6vp6-dtail-4.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >     permission_test.go:84: Didn't expect permissions to read file!
       >     permission_test.go:88: /usr/bin/setfacl -m m::r-- /tmp/acltest -> fork/exec /usr/bin/setfacl: no such file or directory
       >     permission_test.go:94: /usr/bin/setfacl -b -m u::---,g:nixbld:r--,o::--- /tmp/acltest -> fork/exec /usr/bin/setfacl: no such file or directory
       >     permission_test.go:103: /usr/bin/setfacl -b -m u::---,g::---,o::--- /tmp/acltest -> fork/exec /usr/bin/setfacl: no such file or directory
       >     permission_test.go:107: /usr/bin/setfacl -m m::r-- /tmp/acltest -> fork/exec /usr/bin/setfacl: no such file or directory
       >     permission_test.go:110: Didn't expect permissions to read file!
       > --- FAIL: TestLinuxACL (0.00s)
       > FAIL
       > FAIL    github.com/mimecast/dtail/internal/io/fs/permissions    0.006s
       > FAIL
       For full logs, run 'nix log /nix/store/rjlyyi2rxliz6kz316mnnanvxdhk6vp6-dtail-4.0.0.drv'.
```
