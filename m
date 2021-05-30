From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Sun, 30 May 2021 21:15:50 +0000
Message-ID: <115590.c851062469@nixpkgs.nixlore.dev>
In-Reply-To: <115590@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#issuecomment-851062469
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a small user report: I was looking for a module to help set up iscsi and found this and tried it out. I rebased it on nixos-20.09.
> 
> I'm doing the simplest possible thing: starting an initiator for one remote volume, manually, not at boot time (so only using `services.openiscsi`). Everything worked fine for me.
> 
> If I may make the smallest nitpick: `/etc/iscsi/initiatorname.iscsi` is missing a trailing newline.

Some questions here if you don't mind. I have a similar use case so I cherry-picked those modules to 20.09.

1. Is it true that I do not need the `root-initiator` on my client machine, if there is no requirement of mounting the remote disk at boot time?
2. When I add the following configuration to my NixOS configuration, I am getting `bas-setting` (i.e. it complains about the systemd unit file for iscsid.service). 

``` nix
    services.openiscsi = {
      enable = true;
      enableAutoLoginOut = true;
      discoverPortal = "10.77.1.119";
      name = "iqn.2021-05.org.linux-iscsi.initiatorhost:laborfactory";
    };
```

And the `systemd` status:

``` bash
$ systemctl status iscsid.service
● iscsid.service
     Loaded: bad-setting (Reason: Unit iscsid.service has a bad unit file setting.)
     Active: inactive (dead)
TriggeredBy: ● iscsid.socket
```

Do you have any suggetions on how to debug?

My attempt so far was to locate the unit file by

``` bash
$ systemctl show -p FragmentPath iscsid.service
FragmentPath=/nix/store/ly6smc6spj2qncrck9sb9kh8kmmwgcpi-unit-iscsid.service/iscsid.service
```

And the unit file looks like:

```
$ cat /nix/store/ly6smc6spj2qncrck9sb9kh8kmmwgcpi-unit-iscsid.service/iscsid.service
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/20dyxqvd9rnwzdnpdzb8vnv8w3vwa8wx-glibc-locales-2.31-74/lib/locale/locale-archive"
Environment="PATH=/nix/store/vr96j3cxj75xsczl8pzrgsv1k57hcxyp-coreutils-8.31/bin:/nix/store/ax8vv1ds6l81jx8cmflx3fvcl9jdxd2w-findutils-4.7.0/bin:/nix/store/rxkghln0km9axapv94iz3pcsln6ricms-gnugrep-3.4/bin:/nix/store/gdr4s4xx41n8krk9carr8amvncy8x3p3-gnused-4.8/bin:/nix/store/zpzn7c5g58srji21flwqmxzbnaa8w29j-systemd-246.6/bin:/nix/store/vr96j3cxj75xsczl8pzrgsv1k57hcxyp-coreutils-8.31/sbin:/nix/store/ax8vv1ds6l81jx8cmflx3fvcl9jdxd2w-findutils-4.7.0/sbin:/nix/store/rxkghln0km9axapv94iz3pcsln6ricms-gnugrep-3.4/sbin:/nix/store/gdr4s4xx41n8krk9carr8amvncy8x3p3-gnused-4.8/sbin:/nix/store/zpzn7c5g58srji21flwqmxzbnaa8w29j-systemd-246.6/sbin"
Environment="TZDIR=/nix/store/9jp4dspz5s53wx3803f99ck8lyfri1jf-tzdata-2020c/share/zoneinfo"
```

Thanks!

---------

Just FYI, when I ran the following command:

``` bash
$ sudo iscsiadm --mode discoverydb --type sendtargets --portal 10.77.1.119 --discover
[sudo] password for breakds:
iscsiadm: iscsid is not running. Could not start it up automatically using the startup command in the /etc/iscsi/iscsid.conf iscsid.startup setting. Please check that the file exists or that your init scripts have started iscsid.
iscsiadm: can not connect to iSCSI daemon (111)!
iscsiadm: Cannot perform discovery. Initiatorname required.
iscsiadm: Could not perform SendTargets discovery: could not connect to iscsid
```

It complains about not being able to connect to iSCSI daemon, which I believe it means `iscsid.service`. However, it seems that `iscsid.service` does not run any command. I guess that is the part which confuses me the most. Do we expect to see anything running with in `iscsid.service` systemd service? Thanks in advance, and sorry about my unfamiliarity with iSCSI.
