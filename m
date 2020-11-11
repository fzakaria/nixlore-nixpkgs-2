From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitea cannot use Postfix sendmail
Date: Wed, 11 Nov 2020 12:59:45 +0000
Message-ID: <103446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103446
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Gitea cannot be configured with `sendmail` as the mailer when using Postfix (which wraps `sendmail` with a setuid wrapper).  When trying to send a test email this is the result:

> Failed to send a testing email to 'no-reply@localhost': gomail: could not send email 1: signal: aborted (core dumped)

**To Reproduce**

1. Save this configuration as `gitea.nix`
```nix
{ config, lib, pkgs, ... }:

{
  imports = [
    <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>
  ];

  config = {
    networking.firewall.enable = false;

    services.postfix.enable = true;

    services.gitea.enable = true;
    services.gitea.disableRegistration = true;
    services.gitea.settings = {
      mailer = {
        ENABLED = true;
        MAILER_TYPE = "sendmail";
        FROM = "do-not-reply@example.org";
        SENDMAIL_PATH = "${pkgs.system-sendmail}/bin/sendmail";
      };
    };

    systemd.services.gitea-add-user = {
      description = "gitea-add-user";
      wants = [ "gitea.service" ];
      wantedBy = [ "multi-user.target" ];
      path = [ pkgs.gitea ];
      script = "${pkgs.gitea}/bin/gitea admin create-user --admin --username test --password totallysafe --email test@localhost";
      serviceConfig = {
        Restart = "always";
        User = "gitea";
        Group = "gitea";
        WorkingDirectory = config.services.gitea.stateDir;
      };
      environment = {
        GITEA_WORK_DIR = config.services.gitea.stateDir;
      };
    };

    environment.systemPackages = [ pkgs.gitea ];

    services.openssh.enable = true;

    users.users.root.initialHashedPassword = "";
    users.mutableUsers = false;
  }; 
}
```
2. Then in your terminal run
```console
$ nix-build '<nixpkgs/nixos>' -A vm --arg configuration ./gitea.nix
$ QEMU_NET_OPTS="hostfwd=tcp::3000-:3000" result/bin/run-nixos-vm
```
3. Navigate your browser to http://localhost:3000/ and login using the credentials

> User: test
> Password: totallysafe

4. Then navigate to “Site Administration > Configuration > SMTP Mailer Configuration” and enter an email address in the “Send Testing Email” fields, e.g. `no-reply@localhost`

**Expected behavior**

Get a delivery error or something like that and not a core dump.

**Screenshots**

N/A

**Additional context**

I think this might be connected with the fact that Postfix wraps sendmail with a setuid wrapper and the systemd sandbox for Gitea is rather tight.  I have not yet found out which system calls and/or capabilities have to be allowed to make this work.

**Notify maintainers**

@disassembler @aanderse @kolaente @ma27

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.1698.96052f35023 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - nixpkgs: `/etc/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: gitea
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103446
