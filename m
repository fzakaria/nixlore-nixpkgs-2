From: "nothingmuch" <nothingmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: illum - increasing brightness cycles through low values
Date: Fri, 25 Mar 2022 00:28:42 +0000
Message-ID: <165717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165717
X-GitHub-Login: nothingmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When pressing the increase brightness hotkey, the value cycles through several very low settings. Decrease brightness key works normally.

I can echo the right value into `/sys/class/backlight/intel_backlight/brightness` in order to be able to get back to a usable brightness.

The illum service was previously enabled and was working with sway. After switching from sway back to i3 due to stability issues, it was upgraded and I only noticed that it broke a while later so I'm not sure exactly which configuration change led to it. Honestly it could have even been broken before this switch, I don't know.

Confusingly there are several versions in my nix store which all claim to be `illum-+` when given the `-V` option. I tested all of these, two of them have the issue:
```
> ls /nix/store/*-illum-0*/bin/illum-d
/nix/store/2838q6kqsq86qwj2zrxyfc2q2cb84p65-illum-0.4/bin/illum-d
/nix/store/3im2qsi69rpmchhcg7yn6gyd5bhprac2-illum-0.5/bin/illum-d # has bug
/nix/store/3jhi3ab12nq3a206kn5bjxh3j44kqbg0-illum-0.4/bin/illum-d 
/nix/store/624vjp0zg5jfwf9pcs8jmzrg0nw1a2ny-illum-0.4/bin/illum-d
/nix/store/a5ygx2j3rh8ga8vna2iqbv7szq6nzjcx-illum-0.4/bin/illum-d # has bug
/nix/store/aiy4xdjvwasybig3vb4dpxcy61mqhzzv-illum-0.4/bin/illum-d
```
The versions with the bug have a different output e.g.:
```
> sudo /nix/store/a5ygx2j3rh8ga8vna2iqbv7szq6nzjcx-illum-0.4/bin/illum-d
<6>using /sys/devices/pci0000:00/0000:00:02.0/backlight/acpi_video0 as a backlight
<6>using /sys/devices/pci0000:00/0000:00:02.0/drm/card0/card0-eDP-1/intel_backlight as a backlight
<6>using /sys/devices/LNXSYSTM:00/LNXSYBUS:00/PNP0A08:00/LNXVIDEO:00/input/input2/event1 as an input dev
<6>using /sys/devices/platform/INT33D5:00/input/input5/event5 as an input dev
```
and its `.drv`:
[nhk9gb1sczqi2md4zq70q1b8kvh950h9-illum-0.4.drv.txt](https://github.com/NixOS/nixpkgs/files/8346463/nhk9gb1sczqi2md4zq70q1b8kvh950h9-illum-0.4.drv.txt)

As compared to the working ones, e.g.:
```
> sudo /nix/store/aiy4xdjvwasybig3vb4dpxcy61mqhzzv-illum-0.4/bin/illum-d
<6>using event5 as an input dev
<6>using event1 as an input dev
```
and its `.drv`: [by7wvv9mmhy8w2kj5avh9ba35dnl4jda-illum-0.4.drv.txt](https://github.com/NixOS/nixpkgs/files/8346457/by7wvv9mmhy8w2kj5avh9ba35dnl4jda-illum-0.4.drv.txt)

I'm not sure how to trace back from the drvs to how it was included and in which generation of my system, so I just attached them here. Is the right thing to do to bisect nixpkgs? Illum's upstream? Not sure how to proceed.

### Steps To Reproduce

1. arrange for a more recent version of illum (possibly requiring my dodgy laptop to replicate)
2. press increase brightness hotkey

### Expected behavior

Laptop screen brightness should increase until maximum value

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.15, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-21.11pre306621.439b1605227, nixos-20.09-20.09.4393.068984c00e0"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165717
