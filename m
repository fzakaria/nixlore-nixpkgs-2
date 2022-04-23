From: "wernerb" <wernerb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Sat, 23 Apr 2022 13:27:31 +0000
Message-ID: <169693.c1107472065@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1107472065
X-GitHub-Login: wernerb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi 

Indeed permissions is not the issue. Isn't your warning just because you are downgrading?

For me it feels like the aarch64 version:
```
"/nix/store/h5k31zlk8j216523prxwwqxn8bdlakpl-systemd-250.4/lib/systemd/boot/efi/systemd-bootaa64.efi
```
Has something wrong. It would explain why the actual update command is not working which I referred to already. 

This error is happening:
```
Source file "/nix/store/h5k31zlk8j216523prxwwqxn8bdlakpl-systemd-250.4/lib/systemd/boot/efi/systemd-bootaa64.efi" does not carry version information!
```

I am guessing because this issue is not getting as much attention that it is only a problem for the aarch64 efi file of systemd-250.4
