From: "angryzor" <angryzor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Sat, 15 Jul 2023 15:26:33 +0000
Message-ID: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671
X-GitHub-Login: angryzor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Before a recent update of my system (running VirtualBox Guest Additions 6.1.40 r154048), guest screen resizing worked using the VMSVGA video adapter. A recent update of NixOS updates the Guest Additions to 7.0.8 r156879 and now this feature is no longer working properly.

### Steps To Reproduce
1. Run NixOS in a VirtualBox VM, configure VMSVGA adapter.
2. Enable guest additions with `virtualisation.virtualbox.guest.enable = true;`.
3. Try to resize the VM window.

### Expected behavior
Guest screen should resize to fill window.

### Additional context
Relevant diff of the VBox log between the 2 NixOS generations:
```diff
1679,1691d1679
< VMMDev: Guest Log: 14:55:06.645003 main     VBoxService 6.1.40 r154048 (verbosity: 0) linux.amd64 (Oct 11 2022 16:03:32) release log
< VMMDev: Guest Log: 14:55:06.645005 main     Log opened 2023-07-15T14:55:06.644996000Z
< VMMDev: Guest Log: 14:55:06.645067 main     OS Product: Linux
< VMMDev: Guest Log: 14:55:06.645108 main     OS Release: 5.15.113
< VMMDev: Guest Log: 14:55:06.645128 main     OS Version: #1-NixOS SMP Wed May 24 16:36:55 UTC 2023
< VMMDev: Guest Log: 14:55:06.645147 main     Executable: /nix/store/ip7v78fvhv8aq0s8ihsvj63nqakyyzvs-VirtualBox-GuestAdditions-6.1.40-5.15.113/bin/VBoxService
< VMMDev: Guest Log: 14:55:06.645147 main     Process ID: 645
< VMMDev: Guest Log: 14:55:06.645148 main     Package type: LINUX_64BITS_GENERIC
< VMMDev: Guest Log: 14:55:06.648322 main     6.1.40 r154048 started. Verbose level = 0
< VMMDev: Guest Log: 14:55:06.648547 main     vbglR3GuestCtrlDetectPeekGetCancelSupport: Supported (#1)
< Guest Control: GUEST_MSG_REPORT_FEATURES: 0x7, 0x8000000000000000
< GUI: UISession::sltAdditionsChange: GA state change event came, notifying listeners
< GUI: UIMachineLogicNormal::sltCheckForRequestedVisualStateType: Requested-state=1, Machine-state=6
---
> VMMDev: Guest Log: 15:02:04.335656 main     VBoxService 7.0.8 r156879 (verbosity: 0) linux.amd64 (Apr 17 2023 18:38:33) release log
> VMMDev: Guest Log: 15:02:04.335659 main     Log opened 2023-07-15T15:02:04.335650000Z
> VMMDev: Guest Log: 15:02:04.335734 main     OS Product: Linux
> VMMDev: Guest Log: 15:02:04.336580 main     OS Release: 6.1.37
> VMMDev: Guest Log: 15:02:04.336655 main     OS Version: #1-NixOS SMP PREEMPT_DYNAMIC Sat Jul  1 11:16:27 UTC 2023
> VMMDev: Guest Log: 15:02:04.336726 main     Executable: /nix/store/53d62dqgh899r0lwrr34qh8pvmnqp1g2-VirtualBox-GuestAdditions-7.0.8-6.1.37/bin/VBoxService
> VMMDev: Guest Log: 15:02:04.336727 main     Process ID: 654
> VMMDev: Guest Log: 15:02:04.336727 main     Package type: LINUX_64BITS_GENERIC
> VMMDev: Guest Log: 15:02:04.350156 main     VMSVGA DRM resizing client not started, rc=VERR_FILE_NOT_FOUND
> VMMDev: Guest Log: 15:02:04.350234 main     7.0.8 r156879 started. Verbose level = 0
> VMMDev: Guest Log: 15:02:04.350638 main     vbglR3GuestCtrlDetectPeekGetCancelSupport: Supported (#1)
> GUI: UISession::sltAdditionsChange: GA state change event came, notifying listeners
> GUI: UIMachineLogicNormal::sltCheckForRequestedVisualStateType: Requested-state=1, Machine-state=6
> Guest Control: GUEST_MSG_REPORT_FEATURES: 0xf, 0x8000000000000000
```
Note the line `VMSVGA DRM resizing client not started, rc=VERR_FILE_NOT_FOUND`

I found out that `VBoxClient --vmsvga` is not running (`ps` output):
```
user      932       1  0 17:01 ?        00:00:00 /nix/store/53d62dqgh899r0lwrr34qh8pvmnqp1g2-VirtualBox-GuestAdditions-7.0.8-6.1.37/bin/VBoxClient --clipboard
user      934     932  0 17:01 ?        00:00:00 /nix/store/53d62dqgh899r0lwrr34qh8pvmnqp1g2-VirtualBox-GuestAdditions-7.0.8-6.1.37/bin/VBoxClient --clipboard
user      947       1  0 17:01 ?        00:00:00 /nix/store/53d62dqgh899r0lwrr34qh8pvmnqp1g2-VirtualBox-GuestAdditions-7.0.8-6.1.37/bin/VBoxClient --seamless
user      949     947  0 17:01 ?        00:00:00 /nix/store/53d62dqgh899r0lwrr34qh8pvmnqp1g2-VirtualBox-GuestAdditions-7.0.8-6.1.37/bin/VBoxClient --seamless
user      955       1  0 17:01 ?        00:00:00 /nix/store/53d62dqgh899r0lwrr34qh8pvmnqp1g2-VirtualBox-GuestAdditions-7.0.8-6.1.37/bin/VBoxClient --draganddrop
user      957     955  0 17:01 ?        00:00:00 /nix/store/53d62dqgh899r0lwrr34qh8pvmnqp1g2-VirtualBox-GuestAdditions-7.0.8-6.1.37/bin/VBoxClient --draganddrop
```
Manually running `/nix/store/53d62dqgh899r0lwrr34qh8pvmnqp1g2-VirtualBox-GuestAdditions-7.0.8-6.1.37/bin/VBoxClient --vmsvga` fixes the problem for the current session.

### Notify maintainers

@K900 , @erdnaxe

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.1532.aed4b19d312`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager-21.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243671
