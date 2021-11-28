From: "kotatsuyaki" <kotatsuyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Sun, 28 Nov 2021 14:13:34 +0000
Message-ID: <147596.c981092721@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-981092721
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did
* `modrobe binder_linux devices=binder,hwbinder,vndbinder`
* `waydroid container start`
* `waydroid session start`

, and I'm observing the same result:

```
$ waydroid session start
[22:05:20] Failed to add service waydroidclipboard: -1
[22:05:20] Failed to add service waydroidusermonitor: -1
```

> @KouAkitaki are you using virito-gpu-gl-pci?

I'm not sure how do I check that. This is the output of `lsmod | grep virtio`, if it's of any use:

```
vmw_vsock_virtio_transport_common    36864  1 vsock_loopback
vsock                  45056  6 vmw_vsock_virtio_transport_common,vsock_loopback,vmw_vsock_vmci_transport
virtio_gpu             69632  80
virtio_dma_buf         16384  1 virtio_gpu
drm_kms_helper        270336  3 virtio_gpu
drm                   581632  20 drm_kms_helper,virtio_gpu
virtio_net             57344  0
virtio_blk             20480  3
net_failover           20480  1 virtio_net
virtio_pci             24576  0
virtio_pci_modern_dev    16384  1 virtio_pci
virtio_rng             16384  0
rng_core               20480  1 virtio_rng
virtio_console         36864  1
virtio_balloon         24576  0
virtio_ring            45056  7 virtio_rng,virtio_console,virtio_balloon,virtio_gpu,virtio_pci,virtio_blk,virtio_net
virtio                 16384  7 virtio_rng,virtio_console,virtio_balloon,virtio_gpu,virtio_pci,virtio_blk,virtio_net
```
