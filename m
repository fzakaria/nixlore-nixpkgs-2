From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Amazon-init fails due to OOM - t3a.nano ec2 instance with 512 MB RAM
Date: Sat, 17 Apr 2021 23:12:19 +0000
Message-ID: <119760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119760
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am trying to use amazon-init with t3a.nano AWS EC2 instances. Problem is that `nixos-rebuild switch` invoked via `amazon-init.nix` gets killed with OOM. In user-data I have a `configuration.nix` file that specifies:

`
swapDevices = [{ device = "/swapfile"; size = 1024; }];
`
but there is no way for this to get applied. Of course I could manually connect to the instance and do something like:
```
fallocate -l 1G /swapfile
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile
```and afterwards invoke `nixos-rebuild switch`. However I use an auto-scaling group that automatically provisions a bunch of instances so a manual intervention is not really feasible. Another workaround is probably to use some AMI that i'd manually build (which somehow first enables swap), but i'd rather use the "official" NixOS one.

**To Reproduce**

Deploy AWS EC2 t3a.nano instance and specify some configuration.nix in user-data. Inspect machine to see that no change was applied. In `dmesg` you can see a notice about `nix-build` getting killed.

Same issue probably occurs in other memory constrained environments.

Should not really be relevant but I use Terraform for provisioning and https://github.com/tweag/terraform-nixos/tree/master/aws_image_nixos to get AMI ids.

**Expected behavior**

amazon-init should preferrably check whether available memory <= 512 MB and automatically create some temporary swap space just to make `nixos-rebuild switch` go through. Possibly check that there is no swap partition already and if that is the case create a temporary named 1 GB file inside /tmp and remove it upon script termination.

**Notify maintainers**

?
@urbas

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.74, NixOS, 20.09.1632.a6a3a368dda (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119760
