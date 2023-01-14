From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since systemd-251.3 mdadm doesn't start at boot time
Date: Sat, 14 Jan 2023 10:49:19 +0000
Message-ID: <196800.c1382712060@nixpkgs.nixlore.dev>
In-Reply-To: <196800@nixpkgs.nixlore.dev>
References: <196800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196800#issuecomment-1382712060
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just discovered I can't boot one of my machines with RAID and LUKS as well after updating to 22.11.

The same case for me, after I re-booted my headless NAS upgraded to NixOS 22.11. Which sucks - no display, no keyboard - needed to move the machine to investigate.

> This seems to be the same issue as #199551. As a workaround, you can refer to the device using the `/dev/disk/by-id/md-name-…` links.

The workaround - configuration rework - works for me too, but I have a bit more complex disk setup with multiple raids for the NAS.

Luckily, the system successfully booted to previous generation - boot entry. So, I could spin up the system.

---

**Multiple mdadm RAIDs**

Drives configuration:
```
- NVMe drive:
  - LUKS
    - LVM
      - `/` - system
- 2 pieces of HDD:
  - mdadm in RAID1
    - LUKS
      - LVM
        - `ext4` mounted on `/storage/hdddata`
- 2 pieces of SSD:
  - mdadm in RAID1
    - LUKS
      - LVM
        - `ext4` mounted on `/storage/ssddata`
```
I could prepare a fix for the configuration. However I didn't want to mess up - mix up IDs of drives. So, I've used following commands:
```
# figure out UUIDs for md127 and md126 virtual RAID devices
lsblk -f

# figure out mdadm's UUIDs for md127 and md126
ls -lh /dev/disk/by-id/md-*
```
Then, I validated, that my pairing is correct by checking new `.../md-uuid...` locations are mapped to correct `.../by-uuid/...` locations by putting them into same `ls -lh ...` command:
```
❯ ls -lh /dev/disk/by-uuid/8ca24d0f-6140-49f0-b8d7-e8810f0b60b6 /dev/disk/by-id/md-uuid-b536ed2e\:1762be89\:58616e54\:d1dac3ba 
lrwxrwxrwx 1 root root 11 Jan 14 11:22 /dev/disk/by-id/md-uuid-b536ed2e:1762be89:58616e54:d1dac3ba -> ../../md127
lrwxrwxrwx 1 root root 11 Jan 14 11:22 /dev/disk/by-uuid/8ca24d0f-6140-49f0-b8d7-e8810f0b60b6 -> ../../md127

❯ ls -lh /dev/disk/by-uuid/7d0120f7-6f50-428e-9aa5-71a5fc44ff7c /dev/disk/by-id/md-uuid-1cc099f4\:94a3981d\:b89715c3\:7a17952f 
lrwxrwxrwx 1 root root 11 Jan 14 11:22 /dev/disk/by-id/md-uuid-1cc099f4:94a3981d:b89715c3:7a17952f -> ../../md126
lrwxrwxrwx 1 root root 11 Jan 14 11:22 /dev/disk/by-uuid/7d0120f7-6f50-428e-9aa5-71a5fc44ff7c -> ../../md126
```
**Note - hint:** after I was done, I figured out, that I could have also used `LABEL` column from `lsblk -f` for matching IDs.
