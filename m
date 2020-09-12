From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-builder failing
Date: Sat, 12 Sep 2020 01:27:56 +0000
Message-ID: <97426.c691375962@nixpkgs.nixlore.dev>
In-Reply-To: <97426@nixpkgs.nixlore.dev>
References: <97426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97426#issuecomment-691375962
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this looks to the the issue:
```EFI variable /sys/firmware/efi/efivars/LoaderSystemToken-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f is shorter than 4 bytes, refusing.```

You can try deleting this file and re-running `bootctl install`, but there might be something else wrong with your UEFI variable storage.  If this doesn't work, you can report the issue upstream in `systemd`. In either case, I don't think this is a NixOS-specific issue.
