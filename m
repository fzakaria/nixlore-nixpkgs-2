From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: fix running VM with `QEMU_NET_OPTS`
Date: Wed, 06 Oct 2021 18:05:58 +0000
Message-ID: <140753.c936814156@nixpkgs.nixlore.dev>
In-Reply-To: <140753@nixpkgs.nixlore.dev>
References: <140753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140753#issuecomment-936814156
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, can't we just do?
```diff
       [
         "-net nic,netdev=user.0,model=virtio"
-        "-netdev user,id=user.0,${forwardingOptions}\${QEMU_NET_OPTS:+,$QEMU_NET_OPTS}"
+        "-netdev user,id=user.0,${forwardingOptions}$QEMU_NET_OPTS"
       ];
```
