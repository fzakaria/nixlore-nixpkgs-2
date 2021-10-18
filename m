From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Mon, 18 Oct 2021 01:16:12 +0000
Message-ID: <139354.c945244797@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-945244797
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens I installed the nvidia driver beta (495) and I saw that `egl-wayland` from nvidia driver is the last version release (1.1.19). So I think `egl-wayland` from the driver will work. But I saw there is a problem in `egl-wayland` from nvidia driver: it's not being linked to `libwayland-server` and `libwayland-client`, see:

```bash
# From Nvidia Driver
❯ ldd /run/opengl-driver/lib/libnvidia-egl-wayland.so
	linux-vdso.so.1 (0x00007ffe0affd000)
	libpthread.so.0 => /nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/libpthread.so.0 (0x00007f0fb80c8000)
	libc.so.6 => /nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/libc.so.6 (0x00007f0fb7f03000)
	libdl.so.2 => /nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/libdl.so.2 (0x00007f0fb7efe000)
	/nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib64/ld-linux-x86-64.so.2 (0x00007f0fb82f9000)
	libwayland-client.so.0 => not found
	libwayland-server.so.0 => not found

# From egl-wayland
❯ ldd /nix/store/f7gffy17hypmdhdyya5x5n1y13fn9pyj-egl-wayland-1.1.9/lib/libnvidia-egl-wayland.so
	linux-vdso.so.1 (0x00007ffc6db30000)
	libwayland-server.so.0 => /nix/store/irv0iagrl3c583m4niizcsbpxqf2l2iw-wayland-1.19.0/lib/libwayland-server.so.0 (0x00007f694aa50000)
	libwayland-client.so.0 => /nix/store/irv0iagrl3c583m4niizcsbpxqf2l2iw-wayland-1.19.0/lib/libwayland-client.so.0 (0x00007f694aa3e000)
	libpthread.so.0 => /nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/libpthread.so.0 (0x00007f694aa1e000)
	libc.so.6 => /nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/libc.so.6 (0x00007f694a859000)
	libffi.so.8 => /nix/store/2z8hacx9dphisbf7syd9hvkiw4578r23-libffi-3.4.2/lib/libffi.so.8 (0x00007f694a84a000)
	/nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib64/ld-linux-x86-64.so.2 (0x00007f694aa79000)
```

I think it's necessary to add `pkgs.wayland` here https://github.com/NixOS/nixpkgs/blob/5abb70031cce69ed75a721dc09f05945279c7171/pkgs/os-specific/linux/nvidia-x11/generic.nix#L43
