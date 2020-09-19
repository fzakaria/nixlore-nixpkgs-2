From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack crashes intermittently
Date: Sat, 19 Sep 2020 00:40:40 +0000
Message-ID: <98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98245
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Slack crashes intermittently (once every few hours). I do knot know what triggers it, although it usually happens right after I send a message.

**Additional context**
Once I ran Slack from the command line and here's the log at the time of the crash:
```
[09/19/20, 10:45:05:771] info: [RTM] (T029T9GUA) Processed 1 message event(s) in 16.8 ms 
[09/19/20, 10:45:05:775] info: [COUNTS] (T029T9GUA) Updated unread_cnt for [REDACTED]: 1 
[09/19/20, 10:45:05:783] info: [UNREAD-COUNTS] (T029T9GUA) Fetching history for unread counting: D01674UKZ8A, waiting 3927 ms 

(slack:12216): libnotify-WARNING **: 10:45:05.966: Failed to connect to proxy

(slack:12216): libnotify-WARNING **: 10:45:05.968: Failed to connect to proxy

(slack:12216): libnotify-WARNING **: 10:45:05.972: Failed to connect to proxy
[09/19/20, 10:45:05:983] info: Store: NEW_NOTIFICATION {
  [REDACTED]
} 
[09/19/20, 10:45:06:422] info: [DND] (T029T9GUA) There are no members in the presence subscription that we need to fetch DND times for! 
[09/19/20, 10:45:06:504] info: [DESKTOP-MIDDLEWARE] (T029T9GUA) Forwarding redux payload to desktop ["unreads"] 
Cannot upload crash dump: cannot exec /usr/bin/wget

Unexpected crash report id length
Failed to get crash dump id.
Report Id: 
zsh: segmentation fault (core dumped)  slack -f
slack -f  34.89s user 7.46s system 0% cpu 14:32:00.44 total
```
And here's the snippet from `journal`, seems to be related to `libgtk-3`:
```
Sep 19 10:45:06 serenity kernel: Code: 1f 84 00 00 00 00 00 0f 1f 00 48 8b 47 18 48 8b 40 10 c3 0f 1f 80 00 00 00 00 48 8b 47 18 48 8b 78 20 e9 23 2c ea ff 0f 1f 00 <48> 8b >
Sep 19 10:45:06 serenity kernel: slack[12216]: segfault at 18 ip 00007fc9e72b8460 sp 00007ffcf8da6cc8 error 4 in libgtk-3.so.0.2404.17[7fc9e70b4000+35b000]
```
**Notify maintainers**
@mmahut

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.7, NixOS, 21.03.20200911.6d4b933 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(utdemir): `""`
 - nixpkgs: `/nix/store/r54643sms1ziygm6lkxr062pxy2sjggr-yddp3dcz27j1hhnkw40763aplxxmdydz-source`
```
Using nixpkgs revision:  `6d4b93323e7f78121f8d6db6c59f3889aa1dd931`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
  - slack
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98245
