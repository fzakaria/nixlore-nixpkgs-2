From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Thu, 03 Sep 2020 14:21:12 +0000
Message-ID: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation for this change
This implements checks (assertions and warnings) supported by the module system directly, instead of just being a NixOS option (see [nixos/modules/misc/assertions.nix](https://github.com/NixOS/nixpkgs/blob/53bce4da36f7a789929c983d29aebbaf873c7bef/nixos/modules/misc/assertions.nix)).

This has the following benefits:
- It allows cleanly redoing the user interface. The new implementation specifically allows:
  - disabling checks
  - converting errors to warnings
- Checks can now be specified easily from within submodules, which previously wasn't possible and needed workarounds
  - In particular this also allows using `mkRemovedOptionModule` and co. from within submodules

#### Usage
Checks can now be defined in any module (even submodules) like this:
```nix
{ config, options, ... }: {
  _module.checks.gpgSshAgent = {
    check = config.programs.gnupg.agent.enableSSHSupport -> !config.programs.ssh.startAgent;
    message = "If you have ${options.programs.gnupg.agent.enableSSHSupport} enabled,"
      + " you can't enable ${options.programs.ssh.startAgent} as well!";
  };

  _module.checks.grafanaPassword = {
    check = config.services.grafana.database.password == "";
    message = "The grafana password defined with ${options.services.grafana.database.password}"
      + " will be stored as plaintext in the Nix store!";
    # This is a non-fatal warning
    type = "warning";
  };
}
```
Triggered assertion will display the attribute name they were defined as in `[..]`:
```
trace: warning: [grafanaPassword] The grafana password defined with
  services.grafana.database.password will be stored as plaintext in the Nix store!
error: Failed checks:
- [gpgSshAgent] If you have programs.gnupg.agent.enableSSHSupport
  enabled, you can't enable programs.ssh.startAgent as well!
```
This allows you to easily disable them or convert an assertion to a warning by using the same attribute that was printed:
```nix
{
  # Change the assertion into a non-fatal warning
  _module.checks.gpgSshAgent.type = "warning";

  # We don't care about this warning, disable it
  _module.checks.grafanaPassword.enable = false;
}
```
See the manual changes for more details (such as how submodule assertions work). Here is a screenshot of it:

![Screen Shot 2020-11-30 at 23 59 31](https://user-images.githubusercontent.com/20525370/100675917-25e03c80-3368-11eb-9306-e9a92fc3f47c.png)

Fixes https://github.com/NixOS/nixpkgs/issues/96006

Ping @roberth @nbp @shlevy @edolstra @jD91mZM2 @aanderse

Best reviewed commit-by-commit

Note that in order to be able to change checks (disable or convert to warning), they _need_ to be defined using `_module.checks`, such that they have a name you can reference. Checks defined using the NixOS options `assertions` or `warnings` can't be changed (even though they're implemented using `_module.checks` now). While the intention is that all of the assertions/warnings in NixOS be given a name and be converted to `_module.checks` eventually, this PR doesn't do that so it stays manageable in size.

### Things done

- [x] Wrote tests
- [x] Wrote docs
- [x] Tested performance (no measurable difference for my machines configs)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97023
base-commit: 85298db412bc3f768d0eba099f69a8014525c5dc
