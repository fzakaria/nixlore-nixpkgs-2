From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luks: automatic tpm unlocking
Date: Sun, 29 Aug 2021 04:20:48 +0000
Message-ID: <134577.c907726793@nixpkgs.nixlore.dev>
In-Reply-To: <134577@nixpkgs.nixlore.dev>
References: <134577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134577#issuecomment-907726793
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@floki Yeah, it's not going to be a smooth transition from this method to systemd-cryptenroll. Here the user has to specify the handle and pcrs, with systemd I believe it's stored in the LUKS header. You'd have to remove the key and re-register it to convert from one to the other. 

Though I've noticed [archwiki](https://wiki.archlinux.org/title/Trusted_Platform_Module#Data-at-rest_encryption_with_LUKS) mentions that systemd-cryptsetup actually does have an executable:

> To test that the key works, run the following command while the LUKS volume is closed: 
> /usr/lib/systemd/systemd-cryptsetup attach mapping_name /dev/sdX - tpm2-device=/path/to/tpm2_device

So theoretically we can use that in the boot script now, and transition to the function built into systemd when we get a systemd initrd.

But I can't find \*any\* other documentation on how to use this program. Running it with "--help" just gives me `This program requires at least two arguments.`. So I feel like they really don't want us calling this executable directly, and its behaviour could change in weird ways later. Though I could take a peek in the source code.
