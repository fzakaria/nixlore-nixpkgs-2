From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages are still built against zfsStable when boot.zfs.enableUnstable
Date: Sat, 21 Aug 2021 10:47:35 +0000
Message-ID: <109031.c903098032@nixpkgs.nixlore.dev>
In-Reply-To: <109031@nixpkgs.nixlore.dev>
References: <109031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109031#issuecomment-903098032
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a quick look at how much an overlay would cost us in rebuilds and it doesn't look like much. The only major dependent in my system closure is libvirt which takes a few minutes to build at worst.

All packages that depend on zfs
- bareos
- ceph
- ceph
- ceph-client
- ceph-csi
- collectd
- collectd-data
- diffoscope
- docker-machine-kvm
- docker-machine-kvm2
- easysnap-unstable
- gnome-boxes
- libguestfs
- libguestfs
- libvirt
- libvirt-glib
- libvmi
- minikube
- minishift
- nixops-with-plugins
- ocaml-libvirt
- partitionmanager
- perl5.32.1-Sys-Virt
- perl5.34.0-Sys-Virt
- python3.8-guestfs
- python3.8-libvirt
- python3.9-guestfs
- python3.9-libvirt
- qemu
- ruby2.6.8-ruby-libvirt
- ruby2.7.4-ruby-libvirt
- ruby3.0.2-ruby-libvirt
- samba
- sanoid
- terraform-provider-libvirt
- terraform-provider-libvirt
- terraform-with-plugins
- vagrant
- virt-manager
- virt-manager
- virt-manager-qt
- virt-manager-qt
- virt-top
- virt-viewer
- virt-viewer
- virtlyst
- zfs
- zfstools

I think that makes it a straightforward and easy solution without many downsides.
