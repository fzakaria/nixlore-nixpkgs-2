From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware segmentation fault
Date: Tue, 31 May 2022 07:48:57 +0000
Message-ID: <175570.c1141784640@nixpkgs.nixlore.dev>
In-Reply-To: <175570@nixpkgs.nixlore.dev>
References: <175570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175570#issuecomment-1141784640
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like underwrapped vmware's `zenity` tool:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p vmware-workstation

[nix-shell:~]$ /nix/store/1ndv0jg5yc1pcvawfb8r14a5xm6m7vdx-vmware-workstation-16.2.3/lib/vmware/bin/vmware-zenity --error --text 'foo'
Segmentation fault (core dumped)

$  /nix/store/1ndv0jg5yc1pcvawfb8r14a5xm6m7vdx-vmware-workstation-16.2.3/lib/vmware/bin/vmware-zenity
Segmentation fault (core dumped)

$ lddtree /nix/store/1ndv0jg5yc1pcvawfb8r14a5xm6m7vdx-vmware-workstation-16.2.3/lib/vmware/bin/vmware-zenity
vmware-zenity => /nix/store/1ndv0jg5yc1pcvawfb8r14a5xm6m7vdx-vmware-workstation-16.2.3/lib/vmware/bin/vmware-zenity (interpreter => /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/ld-linux-x86-64.so.2)
    librt.so.1 => not found
    libdl.so.2 => not found
    libgcc_s.so.1 => not found
    libpthread.so.0 => not found
    libc.so.6 => not found
    ld-linux-x86-64.so.2 => /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/ld-linux-x86-64.so.2
```

We patch some important binaries at https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/vmware-workstation/default.nix#L179-L193 , but not `zenity`. I think it's a bug.

/cc @deinferno
