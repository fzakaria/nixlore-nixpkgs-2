From: "jbshirk" <jbshirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop upgrade to v 1.36.3 results in core dump when starting
Date: Mon, 17 May 2021 19:01:57 +0000
Message-ID: <123398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123398
X-GitHub-Login: jbshirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Signal 1.36.1 alerted me that it must be upgraded. I upgraded so:

**To Reproduce**
Steps to reproduce the behavior:
1. $ nix-env -iA nixos.signal-desktop
2. launch via KDE desktop. App freezes and does not complete.
3.  [ attempt to launch via cmd]: $ nix-env -iA nixos.signal-desktop

Set Windows Application User Model ID (AUMID) { appUserModelId: 'org.whispersystems.signal-desktop' }
NODE_ENV production
NODE_CONFIG_DIR /nix/store/a1rnxdqafxmsqf96wsl0wm6hr8mq80jv-signal-desktop-1.36.3/lib/Signal/resources/app.asar/config
NODE_CONFIG {}
ALLOW_CONFIG_MUTATIONS undefined
HOSTNAME undefined
NODE_APP_INSTANCE undefined
SUPPRESS_NO_CONFIG_WARNING undefined
SIGNAL_ENABLE_HTTP undefined
userData: /home/joe/.config/Signal
config/get: Successfully read user config file
x-attr dependncy did not load successfully
config/get: Successfully read ephemeral config file
making app single instance
No protocol specified
Segmentation fault (core dumped)

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
![image](https://user-images.githubusercontent.com/3949396/118541301-85b47f00-b71f-11eb-85d1-0d88f5fcee84.png)

**Additional context**
>>I am not clear "how crashed" it is, as the menus work, and the menu to submit a debug log worked. But the rest of the UI fails to load.

https://debuglogs.org/0caf02b326a9f7b81ed6860ef7e061db0949501ba91d87a4e81e646f891ef26e

**Notify maintainers**

@primeos @vcunat  @gebner @siraben  (sorry if I tagged too many people)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
(I'll have to do this when I get home, if the following is not enough):

NixOs 20.03.3021
KDE Plasma 5.17.5
Kernel 5.4.67

Linked Device Version:

Android

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123398
