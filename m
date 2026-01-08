From: "Plopmenz" <Plopmenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Clover as a boot loader
Date: Thu, 08 Jan 2026 13:46:14 +0000
Message-ID: <124132.c3723952719@nixpkgs.nixlore.dev>
In-Reply-To: <124132@nixpkgs.nixlore.dev>
References: <124132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124132#issuecomment-3723952719
X-GitHub-Login: Plopmenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case there is still interest in this, I have managed to get Clover working as UEFI emulator to boot an UKI on BIOS. This is tied to my specific setup however.
```nix
boot.loader.external = {
      enable = true;
      installHook = "${lib.getExe (
        pkgs.writeShellApplication {
          name = "install-uki";
          runtimeInputs = [
            pkgs.jq
            pkgs.coreutils
            pkgs.sbctl
            pkgs.systemdUkify
            pkgs.binutils
          ]
          ++ lib.optionals (boot == "BIOS") [ pkgs.gptfdisk ];
          text = lib.concatStrings [
            # Set environment
            ''
              boot_json=/nix/var/nix/profiles/system/boot.json
              kernel=$(jq -r '."org.nixos.bootspec.v1".kernel' "$boot_json")
              initrd=$(jq -r '."org.nixos.bootspec.v1".initrd' "$boot_json")
              init=$(jq -r '."org.nixos.bootspec.v1".init' "$boot_json")
              kernelParams=$(jq -r '."org.nixos.bootspec.v1".kernelParams | join(" ")' "$boot_json")

              esp=/boot
              tmp=$(mktemp -d)
            ''

            # Build UKI
            ''
              ukify build \
                --linux="$kernel" \
                --initrd="$initrd" \
                --cmdline="init=$init $kernelParams" \
                --uname "${config.boot.kernelPackages.kernel.modDirVersion}" \
                --os-release "@${config.system.build.etc}/etc/os-release" \
                --output="$tmp/uki.efi"
            ''

            # Sign UKI
            ''
              sbctl sign "$tmp/uki.efi"
            ''

            # Clean up ESP
            ''
              rm -rf "''${esp:?}/*"
            ''

            # Move UKI to ESP
            ''
              mkdir -p "$esp/EFI/BOOT"
              mv "$tmp/uki.efi" "$esp/EFI/BOOT/BOOT${lib.toUpper config.nixpkgs.hostPlatform.efiArch}.EFI"
            ''

            # Emulate UEFI on BIOS to allow UKI booting
            # https://github.com/NixOS/nixpkgs/issues/124132
            # https://wiki.archlinux.org/title/Clover#chainload_systemd-boot
            (lib.optionalString (boot == "BIOS") ''
              clover=${
                let
                  version = "5165";
                in
                pkgs.fetchzip {
                  name = "clover-${version}";
                  url = "https://github.com/CloverHackyColor/CloverBootloader/releases/download/${version}/CloverV2-${version}.zip";
                  sha256 = "sha256-KbaSQMJWNkBwdFKbYALCTfw0XcL5Cnfb2uIDzLdiLI0=";
                }
              }
              boot0=$clover/BootSectors/boot0af
              boot1=$clover/BootSectors/boot1f32
              boot2=$clover/Bootloaders/x64/boot7
              disks=(${
                lib.concatStringsSep " " (map (disk: disk.device) (lib.attrValues config.disko.devices.disk))
              })

              for disk in "''${disks[@]}"; do
                partition="1"
                case "$disk" in
                  *nvme*|*mmcblk*)
                    part="''${disk}p''${partition}"
                    ;;
                  *)
                    part="''${disk}''${partition}"
                    ;;
                esac

                sgdisk --attributes="''${partition}:set:2" "$disk"

                dd if="$boot0" of="$disk" bs=1 count=440 conv=notrunc

                cp "$boot1" "$tmp/new_PBR"
                dd if="$part" of="$tmp/original_PBR" bs=512 count=1 conv=notrunc
                dd if="$tmp/original_PBR" of="$tmp/new_PBR" skip=3 seek=3 bs=1 count=87 conv=notrunc
                dd if="$tmp/new_PBR" of="$part" bs=512 count=1 conv=notrunc
                rm "$tmp/new_PBR" "$tmp/original_PBR"
              done

              cp $boot2 "$esp/boot"
              mkdir -p "$esp/EFI"
              cp -a "$clover/EFI/CLOVER" "$esp/EFI/CLOVER"
              cat << EOF > "$esp/EFI/CLOVER/config.plist"
              <?xml version="1.0" encoding="UTF-8"?>
              <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "https://www.apple.com/DTDs/PropertyList-1.0.dtd">
              <plist version="1.0">
              <dict>
                <key>Boot</key>
                <dict>
                  <key>DefaultVolume</key>
                  <string>EFI</string>
                  <key>DefaultLoader</key>
                  <string>\EFI\BOOT\BOOT${lib.toUpper config.nixpkgs.hostPlatform.efiArch}.EFI</string>
                  <key>Fast</key>
                  <true/>
                </dict>
              </dict>
              <key>GUI</key>
              <dict>
                <key>Custom</key>
                <dict>
                  <key>Entries</key>
                  <array>
                    <dict>
                      <key>Hidden</key>
                      <false/>
                      <key>Disabled</key>
                      <false/>
                      <key>Volume</key>
                      <string>EFI</string>
                      <key>Path</key>
                      <string>\EFI\BOOT\BOOT${lib.toUpper config.nixpkgs.hostPlatform.efiArch}.EFI</string>
                      <key>Title</key>
                      <string>XnodeOS</string>
                      <key>Type</key>
                      <string>Linux</string>
                    </dict>
                  </array>
                </dict>
              </dict>
              </plist>
              EOF
            '')

            # Remove temporary files
            ''
              rm -rf "$tmp"
            ''
          ];
        }
      )}";
    };
```
To support this generically for multiple bootloaders I believe an approach similar to nginx.enableACME makes sense. Clover would have it's own module that takes a list of boot entries as option. Each UEFI only bootloader would get an option (e.g. `enableClover` or `supportBIOS`) to enable Clover and add it's own boot entry to the list. The clover module could export it's install bootloader code as read-only option and this would get appended to the bootloaders own install bootloader code (or any other solution to get around the single bootloader install script).

Clover however does have serious limitation on the boot partition (has to be a raw fat32 partition), and we'll need to somehow decide which disk this resides on (e.g. checking the device of /boot and some logic to convert it back to disk + partition number in case it's specified e.g. by-uuid?)
