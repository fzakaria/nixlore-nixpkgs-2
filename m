From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Sat, 12 Dec 2020 14:26:03 +0000
Message-ID: <97145.c743763739@nixpkgs.nixlore.dev>
In-Reply-To: <97145@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#issuecomment-743763739
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh sorry for the delays and thanks for the ping! So, I've revamped it. It should now:
 - Support a wide range of predefined compressors
 - Allow specifying completely custom compressors with the function method
 - Support cross-compilation
 - Include tests for initrd secrets (which didn't exist beforehand, regardless of compression)

The missing pieces are:
 - getting the zstd and lz4 tests working (I've spent about 15min on this and it's not clear to me why the kernel isn't recognising the resulting initramfs but don't have much motivation to pursue this further). If you'd like to contribute to the former, I'd welcome it; if not, I'd suggest just removing the support for `$motivated_person` to add at a later point in time.
 - cleaning up the commit history. 

EDIT: I would also welcome if you could give this a spin with cross-compilation, I don't currently have a device handy on which I can try this.

cc @elseym who expressed interest in this

@ofborg build nixosTests.initrd-secrets
