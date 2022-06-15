From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtiofsd: 1.2.0 -> 1.3.0
Date: Wed, 15 Jun 2022 04:37:09 +0000
Message-ID: <177712.c1155976935@nixpkgs.nixlore.dev>
In-Reply-To: <177712@nixpkgs.nixlore.dev>
References: <177712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177712#issuecomment-1155976935
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I noticed that both 1.2.0 and 1.3.0 is having some trouble working with qemu, but they works well with cloud-hypervisor. Is this a known issue or am I using it wrong?
```bash
virtiofsd --socket-path /tmp/foo.sock --shared-dir /tmp/foo
qemu-system-x86_64 ... -chardev socket,id=char0,path=/tmp/foo.sock -device vhost-user-fs-pci,queue-size=1024,chardev=char0,tag=share
```
then virtiofsd bails out saying
```
[2022-06-15T04:32:19Z ERROR virtiofsd] Waiting for daemon failed: HandleRequest(InvalidParam)
```

Edit: turned out it was me using it wrong, after following the example from qemu documentations it works fine now.
