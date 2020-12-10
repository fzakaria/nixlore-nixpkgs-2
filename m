From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weechat multiline.pl broken due to legacy Pod::Select being remove from perl
Date: Thu, 10 Dec 2020 01:46:38 +0000
Message-ID: <106506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106506
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've been using [`multiline.pl`](https://github.com/weechat/scripts/blob/master/perl/multiline.pl) in weechat for multi-line message support. After updating to NixOS 20.09 and weechat 2.9, the script no longer works.

When trying to load that script, weechat had the following error:
```
2020-12-10 02:38:00		perl: error: Can't locate Pod/Select.pm in @INC (you may need to install the Pod::Select module) (@INC contains: /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/site_perl/5.32.0/x86_64-linux-thread-multi /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/site_perl/5.32.0 /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/5.32.0/x86_64-linux-thread-multi /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/5.32.0) at /home/syp/.weechat/perl/autoload/multiline.pl line 240.
2020-12-10 02:38:00		perl: error: Can't locate Pod/Select.pm in @INC (you may need to install the Pod::Select module) (@INC contains: /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/site_perl/5.32.0/x86_64-linux-thread-multi /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/site_perl/5.32.0 /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/5.32.0/x86_64-linux-thread-multi /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/5.32.0) at /home/syp/.weechat/perl/autoload/multiline.pl line 240.
2020-12-10 02:38:00		BEGIN failed--compilation aborted at /home/syp/.weechat/perl/autoload/multiline.pl line 240.
2020-12-10 02:38:00	=!=	perl: function "register" not found (or failed) in file "/home/syp/.weechat/perl/autoload/multiline.pl"
2020-12-10 02:38:00		perl scripts loaded: highmon
2020-12-10 02:38:00		Plugins loaded: alias, buflist, charset, exec, fifo, fset, irc, logger, lua, perl, python, relay, script, spell, trigger, xfer
2020-12-10 02:38:00		python: loading script "/nix/store/mx91fb7q7vfvc0zc4l8fx9amhyq1nrcd-wee-slack-2.6.0/share/wee_slack.py"
2020-12-10 02:38:00		python: registered script "slack", version 2.6.0 (Extends weechat for typing notification/search/etc on slack.com)
2020-12-10 02:38:00		Connecting to 2 slack teams.
2020-12-10 02:38:49		fifo: pipe closed
```
**To Reproduce**
Steps to reproduce the behavior:
1. Download the `multiline.pl` from [the official weechat repo](https://github.com/weechat/scripts/blob/master/perl/multiline.pl)
2. Make sure it's on NixOS 20.09 with weechat 2.9
3. Copy the script to `$HOME/.weechat/perl/autoload`

**Expected behavior**
No error message on weechat startup, and the multi-line message works

**Additional context**
I found this issue is already reported at weechat/scripts#421. On Arch linux, this seems to be solved by install the `Pod::Select` manually.

**Notify maintainers**

@lovek323 @lheckemann

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 20.09.2152.e34208e1003 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2152.e34208e1003"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106506
