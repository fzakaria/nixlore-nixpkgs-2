From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: use Fedora's pre-signed UEFI shim to support Secure Boot systems
Date: Mon, 24 Jan 2022 09:08:13 +0000
Message-ID: <156270.c1019871464@nixpkgs.nixlore.dev>
In-Reply-To: <156270@nixpkgs.nixlore.dev>
References: <156270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156270#issuecomment-1019871464
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got something working, it's not quite right yet.

```
❯ sudo mokutil --sb-state
SecureBoot enabled
SecureBoot validation is disabled in shim
```

```nix
{
    # ...
        grub = rec {
          enable = true;
          devices = [ "nodev" ];
          forceInstall = true;
          efiSupport = true;
          efiInstallAsRemovable = false;
          efiBootloaderId = "nixos-grub";
          configurationLimit = 5;
          extraInstallCommands = let
            shim_path = {
              "x86_64-linux" = "\\EFI\\${efiBootloaderId}\\shimx64.efi";
              "aarch64-linux" = "\\EFI\\${efiBootloaderId}\\shima64.efi";
            }.${pkgs.system};
          in ''
            if true; then
              mkdir -p "/boot/EFI/${efiBootloaderId}/"
              cp "${pkgs.shim-signed-fedora}/share/boot/efi/EFI/fedora"/* "/boot/EFI/${efiBootloaderId}/"

              shim_entry=$(efibootmgr |grep '^Boot[0-9]' |grep "Linux Boot Shim" |grep -Po '[0-9A-F]{4}\*' |sed 's/\*//g' |tr '\n' ',' |head -c -1)
              if [[ "$shim_entry" != "" ]] ; then
                sudo efibootmgr --bootnum $shim_entry --delete-bootnum
              fi
              sudo efibootmgr --create --label "Linux Boot Shim" --loader "${shim_path}"
              
              shim_entry=$(efibootmgr |grep '^Boot[0-9]' |grep "Linux Boot Shim" |grep -Po '[0-9A-F]{4}\*' |sed 's/\*//g' |tr '\n' ',' |head -c -1)
              sudo efibootmgr --bootnext "$shim_entry"
            fi
          '';
        };
}
```

this requires packaging `shim-signed` from fedora. I also had to package `mokutil` and then use `mokutil --disable-validation`, then reboot, then use the mokutil menu to "disable secure boot". This only disables it at the shim level, which might be fine anyway since my alternative was hand-enrolling the grub binaries (which ultimately hasn't worked out for me yet, it still just gives a 0x1a error.)
