From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-generate-config: include new device ID for virtio_scsi
Date: Wed, 21 Jul 2021 09:06:47 +0000
Message-ID: <123357.c884023524@nixpkgs.nixlore.dev>
In-Reply-To: <123357@nixpkgs.nixlore.dev>
References: <123357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123357#issuecomment-884023524
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm the original author for that code.

I just realized we should just look at the VirtIO specification and see what valid Device IDs might be generated.

https://docs.oasis-open.org/virtio/virtio/v1.1/virtio-v1.1.html
4.1.2 PCI Device Discovery
```
Any PCI device with PCI Vendor ID 0x1AF4, and **PCI Device ID 0x1000 through 0x107F** inclusive is a virtio device.
```

Emphasis added by me. Let's future proof this and check for all possible Device IDs?
