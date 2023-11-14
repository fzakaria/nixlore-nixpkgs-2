From: "C0RD" <C0RD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Tue, 14 Nov 2023 08:41:30 +0000
Message-ID: <243671.c1809760078@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1809760078
X-GitHub-Login: C0RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The new version of the guest additions starts the resizing service as `VBoxClient --vmsvga-session`, a new service that relies on a kernel module called `vmwgfx`. This kernel module shows errors on my machine. I'm currently not sure if they are relevant:
> > ```
> > May 28 08:42:48 devbox kernel: [drm:vmw_msg_ioctl [vmwgfx]] *ERROR* Failed to open channel.
> > May 28 08:42:48 devbox kernel: [drm:vmw_msg_ioctl [vmwgfx]] *ERROR* Failed to open channel.
> > ```
> 
> `vmwgfx` is VMWare's guest driver. I would be surprised if Virtual Box was using it.

as the smvga-driver used in Virtualbox is taken from vmware it makes sense to rely on vmgfx.

```
Graphics Controller: Specifies the graphics adapter type used by the guest VM. Note that
you must install the Guest Additions on the guest VM to specify the VBoxSVGA or VMSVGA
graphics controller. The following options are available:

– VBoxSVGA: The default graphics controller for new VMs that use Windows 7 or later. This graphics controller improves performance and 3D support when compared to the
legacy VBoxVGA option.

- VBoxVGA: Use this graphics controller for legacy guest OSes. This is the default graphics controller for Windows versions before Windows 7 and for Oracle Solaris. 3D acceleration is not supported for this graphics controller.

- VMSVGA: Use this graphics controller to emulate a VMware SVGA graphics device. This is the default graphics controller for Linux guests.

- None: Does not emulate a graphics adapter type

```
