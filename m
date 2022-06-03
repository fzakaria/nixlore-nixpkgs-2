From: "sandikata" <sandikata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: openGL does not work with Nvidia GPUs
Date: Fri, 03 Jun 2022 08:11:05 +0000
Message-ID: <164436.c1145710826@nixpkgs.nixlore.dev>
In-Reply-To: <164436@nixpkgs.nixlore.dev>
References: <164436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164436#issuecomment-1145710826
X-GitHub-Login: sandikata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not work at all with Nvidia.
The only way is with remote desktop but it's a bit laggy.

sudo qemu-system-x86_64 -enable-kvm -cpu max -smp cores=4,threads=1,sockets=1 -m 6144 -device virtio-vga-gl -display egl-headless,gl=on,rendernode=/dev/dri/renderD128 -spice port=5900,addr=127.0.0.1,disable-ticketing=on -device ES1370 -boot menu=on -drive file=popos.qcow,if=virtio
,cache=none,aio=threads,format=qcow2 -net nic,model=virtio,macaddr=EE:00:D3:47:FE:50 -net bridge,br=br0 -device virtio-tablet-pci -name "PopOS 22.04" -daemonize -bios /usr/share/edk2-ovmf/OVMF_CODE.fd -cdrom ~/Свалени/iso/pop-os_22.04_amd64_intel_6.iso

for example

Nvidia RTX 3050
