From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Mon, 26 Apr 2021 13:26:50 +0000
Message-ID: <118655.c826834484@nixpkgs.nixlore.dev>
In-Reply-To: <118655@nixpkgs.nixlore.dev>
References: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655#issuecomment-826834484
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experience the same issue.
I am using [deploy-rs](https://github.com/serokell/deploy-rs) to deploy configurations to google cloud instances with oslogin. AFAIK, deploy-rs deploys configurations the same way @asymmetric does manually.

Here are my observations.
I created an instance using gs://nixos-cloud-images/nixos-image-21.03.git.6bf223c82e0-x86_64-linux.raw.tar.gz image.
I add ssh key the service account which has `roles/compute.osAdminLogin` role for that instance.
I connect to the instance using generic ssh.
here are errors I see in dmesg:
```
...
[    7.165560] proc: Bad value for 'hidepid'
...
[    7.262941] piix4_smbus 0000:00:01.3: SMBus base address uninitialized - upgrade BIOS or use force_addr=0xaddr
...
[    7.827855] proc: Bad value for 'hidepid'
...
```
Then I add myself to trustedUsers:
```bash
awk 'NR==3{print "  nix.trustedUsers = [\"'$(whoami)'\"];"}1' /etc/nixos/configuration.nix | sudo tee /etc/nixos/configuration.nix
```
Now I see nscd crash:
```
[  417.191421] show_signal_msg: 8 callbacks suppressed
[  417.191423] nscd[814]: segfault at 0 ip 00007fad17c59751 sp 00007fad083040d8 error 4 in libc-2.32.so[7fad17b26000+144000]
[  417.191430] Code: 84 00 00 00 00 00 0f 1f 00 31 c0 c5 f8 77 c3 66 2e 0f 1f 84 00 00 00 00 00 89 f9 48 89 fa c5 f9 ef c0 83 e1 3f 83 f9 20 77 1f <c5> fd 74 0f c5 fd d7 c1 85 c0 0f 85 df 00 00 00 48 83 c7 20 83 e1
```
however, `sudo nixos-rebuild switch` completes succesfully.
Two more crashes:
```
[  468.465760] nscd[1076]: segfault at 0 ip 00007f58484ad751 sp 00007f58389570d8 error 4 in libc-2.32.so[7f584837a000+144000]
[  468.465769] Code: 84 00 00 00 00 00 0f 1f 00 31 c0 c5 f8 77 c3 66 2e 0f 1f 84 00 00 00 00 00 89 f9 48 89 fa c5 f9 ef c0 83 e1 3f 83 f9 20 77 1f <c5> fd 74 0f c5 fd d7 c1 85 c0 0f 85 df 00 00 00 48 83 c7 20 83 e1
[  486.595586] nscd[1121]: segfault at 0 ip 00007fce17812751 sp 00007fcdf9bfc0d8 error 4 in libc-2.32.so[7fce176df000+144000]
[  486.595597] Code: 84 00 00 00 00 00 0f 1f 00 31 c0 c5 f8 77 c3 66 2e 0f 1f 84 00 00 00 00 00 89 f9 48 89 fa c5 f9 ef c0 83 e1 3f 83 f9 20 77 1f <c5> fd 74 0f c5 fd d7 c1 85 c0 0f 85 df 00 00 00 48 83 c7 20 83 e1
```
Then I use deploy-rs to deploy my configuration which is based on nixpkgs-unstable and contains additional setting
```
  systemd.services.fetch-instance-ssh-keys.enable = false;
```
so instance would not fail [fetching ssh keys](https://github.com/NixOS/nixpkgs/pull/114224) which don't exist on oslogin-enabled instance.

deploy-rs fails with:
```
🚀 ℹ️  [deploy] [INFO] Activating profile `system` for node `gcloud-validator`
🚀 ❓ [deploy] [DEBUG] Constructed activation command: sudo -u root /nix/store/xmdr8d1iszw7m36iy9l18d44gzrpgs09-activatable-nixos-system-unnamed-21.05.20210423.1df834e/activate-rs --debug-logs --temp-path '/tmp' activate '/nix/store/xmdr8d1iszw7m36iy9l18d44gzrpgs09-activatable-nixos-system-unnamed-21.05.20210423.1df834e' '/nix/var/nix/profiles/system' --confirm-timeout 30 --magic-rollback --auto-rollback
🚀 ❓ [deploy] [DEBUG] Constructed wait command: sudo -u root /nix/store/xmdr8d1iszw7m36iy9l18d44gzrpgs09-activatable-nixos-system-unnamed-21.05.20210423.1df834e/activate-rs --debug-logs --temp-path '/tmp' wait '/nix/store/xmdr8d1iszw7m36iy9l18d44gzrpgs09-activatable-nixos-system-unnamed-21.05.20210423.1df834e'
🚀 ℹ️  [deploy] [INFO] Creating activation waiter
sudo: you do not exist in the passwd database
🚀 ❓ [deploy] [DEBUG] Wait command ended
🚀 ❌ [deploy] [ERROR] Failed to deploy profile: Waiting over SSH resulted in a bad exit code: Some(1)
```
No more nscd crashes but there is a proc one:
```
[  703.869297] proc: Bad value for 'hidepid'
```
Interesting that sometimes when I run deploy-rs on a fresh instance it applies configuration successfully but later fails again.
