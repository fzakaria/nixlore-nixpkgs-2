From: "jan-kouba" <jan-kouba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tomcat service does not set user group properly
Date: Fri, 11 Mar 2022 16:19:50 +0000
Message-ID: <163682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163682
X-GitHub-Login: jan-kouba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When tomcat service is enabled using nixos options, the machine can't be built.

### Steps To Reproduce

When tomcat service is enabled by `services.tomcat.enable = true` on NixOS 21.11, I get the following error:
```
Failed assertions:
       - users.users.tomcat.group is unset. This used to default to
       nogroup, but this is unsafe. For example you can create a group
       for this user with:
       users.users.tomcat.group = "tomcat";
       users.groups.tomcat = {};
```
### Expected behavior
The machine should build and the service should be started.

### Notify maintainers

@danbst

### Additional context
My understanding of the error is, that user group is not set for the `tomcat` user.
I can fix the error by doing `users.users.tomcat.group = "tomcat"`.

It seems this can be fixed in nixops [here](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/nixos/modules/services/web-servers/tomcat.nix#L204) by adding a line `group = cfg.group;`

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/nix/store/ahxc06z5vxadyj3cm5jv6wmsxnprwmzh-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163682
