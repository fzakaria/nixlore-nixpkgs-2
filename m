From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-nspawn/machinectl containers don't work properly
Date: Mon, 01 Nov 2021 23:52:41 +0000
Message-ID: <144164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144164
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using regular `systemd.nspawn` containers (not `nixos-containers`), many things are not working as they should (ie. as they do on other systemd distributions):
- the container's service is not inserted in systemd's dependency graph
  -  not `wanted` by `machine.target`
  -  nor dependant on needed services, targets and modules
  -  this causes the container to not be automatically started and also might lead to failures and race bugs
- the `KillMode` is set to  `control-group`: this leads to containers failing to stop, then time out after 90s, and then be SIGKILLed everytime the systemd-nspawn@***.service is stopped or the OS is rebooted.
- rebooting from inside the container will just kill the container but will never come back as it should.
- the container is not part of `machine.slice`
- the DevicePolicy is missing
- user namespaces are not used
- etc

All the missing parts are present in the template that the original project provides and which is used by the other distributions: https://github.com/systemd/systemd/blob/6b87254ad1ecb17e4ef88090c356705e55088c8a/units/systemd-nspawn%40.service.in.

It seems that those missing confs are causing many bugs and confusing many users.
I personally didn't want to fully jump to NixOS for the last 3 years because I wanted to be able to run my previous distro in a `systemd-nspawn`  container but it never correctly worked on NixOS even though it's a standard `systemd` technology.

It looks like `nixos-container`s do have a copy of some of those confs (https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/virtualisation/nixos-containers.nix#L258) which is why those containers are usable.

I have seen that the whole architecture is being reworked (https://github.com/NixOS/rfcs/pull/108 and #140669) by @Ma27, but in the meantime, it would be great to copy at least some of those options to make nspawn container's usable! 

I am new to NixOS, but with some directions, I would be happy to make a PR (I guess to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd-nspawn.nix).

For those wanting to use `nspawn` containers right now, here's the strict minimum to have something working similarly to other distributions: 
```
 systemd.nspawn."debian" = {
    enable = true;
    execConfig = {
      "PrivateUsers" = "pick"; # upstream uses "-U" by default
    };
    filesConfig = {
      "PrivateUsersChown" = true; # upstream uses "-U" by default
    };
  };
  systemd.services."systemd-nspawn@debian" = {
    enable = true;
    wantedBy = [ "machines.target" ]; # needed to start
    serviceConfig = {
      "KillMode" = "mixed"; # needed to shutdown properly 
      "RestartForceExitStatus" = "133"; # needed to be able to reboot from inside
      "SuccessExitStatus" = "133"; # needed to be able to reboot from inside
    };
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144164
