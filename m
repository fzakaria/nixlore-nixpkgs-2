From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: omit build id
Date: Fri, 11 Dec 2020 19:20:26 +0000
Message-ID: <106648.c743380307@nixpkgs.nixlore.dev>
In-Reply-To: <106648@nixpkgs.nixlore.dev>
References: <106648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106648#issuecomment-743380307
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested whether the build ID is actually stable now? When I tried this a few weeks ago, it didn't work and the build id was still random.

Yes, it does look like it (though the readelf warning makes it so I'm not *sure*):

Without this PR:

```
Displaying notes found in: .notes
  Owner                 Data size	Description
  Xen                  0x00000006	Unknown note type: (0x00000006)	   description data: 6c 69 6e 75 78 00 
  Xen                  0x00000004	Unknown note type: (0x00000007)	   description data: 32 2e 36 00 
  Xen                  0x00000008	Unknown note type: (0x00000005)	   description data: 78 65 6e 2d 33 2e 30 00 
  Xen                  0x00000008	Unknown note type: (0x00000003)	   description data: 00 00 00 ffffff80 ffffffff ffffffff ffffffff ffffffff 
  Xen                  0x00000008	Unknown note type: (0x0000000f)	   description data: 00 00 00 00 ffffff80 00 00 00 
  Xen                  0x00000008	NT_VERSION (version)	   description data: ffffff80 31 44 ffffff82 ffffffff ffffffff ffffffff ffffffff 
  Xen                  0x00000008	NT_ARCH (architecture)   description data: 00 10 00 ffffff81 ffffffff ffffffff ffffffff ffffffff 
  Xen                  0x00000029	Unknown note type: (0x0000000a)	   description data: 21 77 72 69 74 61 62 6c 65 5f 70 61 67 65 5f 74 61 62 6c 65 73 7c 70 61 65 5f 70 67 64 69 72 5f 61 62 6f 76 65 5f 34 67 62 
  Xen                  0x00000004	Unknown note type: (0x00000011)	   description data: 01 ffffff88 00 00 
  Xen                  0x00000004	Unknown note type: (0x00000009)	   description data: 79 65 73 00 
  Xen                  0x00000008	Unknown note type: (0x00000008)	   description data: 67 65 6e 65 72 69 63 00 
  Xen                  0x00000010	Unknown note type: (0x0000000d)	   description data: 01 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 
  Xen                  0x00000004	Unknown note type: (0x0000000e)	   description data: 01 00 00 00 
  Xen                  0x00000004	Unknown note type: (0x00000010)	   description data: 01 00 00 00 
  Xen                  0x00000008	Unknown note type: (0x0000000c)	   description data: 00 00 00 00 00 ffffff80 ffffffff ffffffff 
  Xen                  0x00000008	Unknown note type: (0x00000004)	   description data: 00 00 00 00 00 00 00 00 
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: 6fe08243f4b43f38bf114798174991a5029dd47e
  Linux                0x00000001	OPEN	   description data: 00 
```

With this PR:

```
readelf --wide --notes /nix/store/x3gw8wy4i7mms36x7bnbd3llbxqymfv8-linux-5.4.81-dev/vmlinux

Displaying notes found in: .notes
  Owner                 Data size	Description
  Xen                  0x00000006	Unknown note type: (0x00000006)	   description data: 6c 69 6e 75 78 00 
  Xen                  0x00000004	Unknown note type: (0x00000007)	   description data: 32 2e 36 00 
  xen-3.0              0x00000005	Unknown note type: (0x006e6558)	   description data: 08 00 00 00 03 
readelf: Warning: note with invalid namesz and/or descsz found at offset 0x50
readelf: Warning:  type: 0xffffffff, namesize: 0x006e6558, descsize: 0x80000000, alignment: 8
```
