From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crash when running as a guest on VirtualBox, after laptop lid reopen
Date: Wed, 10 Jun 2020 11:50:22 +0000
Message-ID: <90044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90044
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running NixOS (19.09, but the same problem on 19.03 and 20.03) inside VirtualBox,
on a MacOS (High Sierra) host.

When the VM is running, shutting the laptop lid, leaving it closed for ~20s,
and reopening it, gives a 100% reproducible crash of the VM.

VirtualBox notes that the VM has aborted... although the debug information provided
does not seem to be (to me) in any way consistent (and thus indicative of the problem).

I haven't found any NixOS specific complaints about this elsewhere... but I
figured that I might as well reach out on the present forum because this is at
least to a degree specific to NixOS:

* It wasn't so on previous versions (18.03, _I think_) of NixOS.
* Other guest Linux systems inside VirtualBox don't exhibit this behavior for me.

If nothing else it might create some insight as to whether this is a problem that's
unique to me.

I've taken some inspiration, though no definitive answers, from here:

https://forums.virtualbox.org/viewtopic.php?f=8&t=93739&start=45 

I acted on all of the below (quotes from forum thread above), but none of the
proposed solutions fixed anything for me:

### Inside the VM:

Turning off power management:

```
  powerManagement.enable = false;
  services.logind.lidSwitch = "ignore";
  services.logind.extraConfig = "IdleAction=ignore";
```

### Turning off various root-level tools in MacOS:

* Caffeine
* Karibinier

(Though admittedely I didn't fully purge these tools, I just stopped the
running program, so there's still an off-chance that a more thorough purge would help)

### On the VirtualBox settings pane:

> my VMs using VMSVGA are very unstable and I'm yet to get a crash with the
> VboxVGA controller. I'll be brave and turn nested paging back on with the
> VboxVGA controller and see what happens

this was status quo for my (19.03) system

> changing Paravirtualization Interface to None.

actual change, but no fix; alternatively:

> and running the guest OS's on their "preferred" virtualization interfaces [..] Linux = KVM

again, no fix

> but I reduce my hard crashing when I disable nested paging

again, no fix

### Global MacOS settings:

> Went to System Preferences / Energy Saver and disabled "Automatic Graphics
> Switching" (which allows me to prioritize higher performing internal Radeon
> GPU over Intel GPU).

again, no fix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90044
