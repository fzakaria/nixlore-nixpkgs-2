From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thinkfan crashes after waking from sleep
Date: Mon, 09 Nov 2020 00:54:32 +0000
Message-ID: <103178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103178
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Not 100% of the time, but often when waking my computer from sleep, thinkfan crashes as seen in `sudo systemctl status thinkfan`, and must be restarted manually with `sudo systemctl restart thinkfan`.

**To Reproduce**
Steps to reproduce the behavior:
1. configure thinkfan as a system service in configuration.nix
2. close computer lid
3. open computer lid
4. run `sudo systemctl status thinkfan` to check
4. repeat 2-4 until crash occurs

**Expected behavior**
thinkfan will work on wake from sleep

**Notify maintainers**
@domenkozar 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.66, NixOS, 21.03pre244416.daaa0e33505 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244416.daaa0e33505, nixos-hardware"`
 - channels(qolen): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: services.thinkfan
# a list of nixos modules affected by the problem
module:
```

**Workaround**

I found a solution to the problem here: https://unix.stackexchange.com/questions/556406/restart-service-after-suspend-after-a-certain-amount-of-time

And indeed when I add the following lines to my configuration.nix, thinkfan does restart and work a few seconds after system wake:
```
systemd.services.thinkfan.after = [ "basic.target" "suspend.target" ];
systemd.services.thinkfan.serviceConfig.Restart = "always";
systemd.services.thinkfan.serviceConfig.RestartSec = "5";
```

without the `RestartSec = "5";` thinkfan fails with "start request repeated too quickly"

I'm not sure if there is a better solution to this problem though, this seems like kind of a hack.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103178
