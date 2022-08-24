From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GnuPG regression with YubiKey
Date: Wed, 24 Aug 2022 22:00:45 +0000
Message-ID: <188228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188228
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GnuPG can no longer see the keys on my YubiKey 5.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable pcscd in the system configuration with `services.pcscd.enable = true;`
2. Enable gpg-agent in the home-manager configuration like
   ```nix
   programs.gpg = {
     enable = true;
     settings = {
       default-key = "AAAA...";
     };
     scdaemonSettings = {
       disable-ccid = true;
     };
   };
   services.gpg-agent = {
     enable = true;
     enableSshSupport = true;
     pinentryFlavor = "gtk2";
   };
   ```
3. Reboot to fully apply changes to services.
4. Run `gpg --card-status`
```text
Reader ...........: Yubico YubiKey OTP FIDO CCID 00 00
Application ID ...: ████████████████████████████████
Application type .: OpenPGP
Version ..........: 1.0
Manufacturer .....: ?
Serial number ....: 12345678
Name of cardholder: [not set]
Language prefs ...: [not set]
Salutation .......:
URL of public key : [not set]
Login data .......: [not set]
Signature PIN ....: not forced
Max. PIN lengths .: 3 -2 0
PIN retry counter : 0 0 0
Signature counter : 0
Signature key ....: [none]
Encryption key....: [none]
Authentication key: [none]
General key info..: [none]
```
### Expected behavior
Expected `gpg --card-status` to output full card information like below (private information redacted).
```text
Reader ...........: Yubico YubiKey OTP FIDO CCID 00 00
Application ID ...: ████████████████████████████████
Application type .: OpenPGP
Version ..........: 3.4
Manufacturer .....: Yubico
Serial number ....: 12345678
Name of cardholder: [not set]
Language prefs ...: [not set]
Salutation .......:
URL of public key : [not set]
Login data .......: [not set]
Signature PIN ....: not forced
Key attributes ...: nistp521 nistp521 nistp521
Max. PIN lengths .: x y z
PIN retry counter : x y z
Signature counter : xxx
KDF setting ......: off
UIF setting ......: Sign=off Decrypt=off Auth=off
Signature key ....: DEAD BEEF DEAD BEEF DEAD  BEEF DEAD BEEF DEAD BEEF
      created ....: 20██-██-██ ██:██:██
Encryption key....: DEAD BEEF DEAD BEEF DEAD  BEEF DEAD BEEF DEAD BEEF
      created ....: 20██-██-██ ██:██:██
Authentication key: DEAD BEEF DEAD BEEF DEAD  BEEF DEAD BEEF DEAD BEEF
      created ....: 20██-██-██ ██:██:██
General key info..: pub  nistp521/0xDEADBEEFDEADBEEF 20██-██-██ Aidan Gauland <...@example.com>
sec>  nistp521/0xDEADBEEFDEADBEEF  created: 20██-██-██  expires: ███
                                   card-no: ████ ████████
ssb>  nistp521/0xDEADBEEFDEADBEEF  created: 20██-██-██  expires: ███
                                   card-no: ████ ████████
ssb>  nistp521/0xDEADBEEFDEADBEEF  created: 20██-██-██  expires: ███
                                   card-no: ████ ████████
```
### Additional context
I am using pcscd instead of having gpg-agent talk to the card directly so that I can also use yubioath-desktop.

This regression seems to have come from PR #183753, going by the commit log on `nixpkgs/pkgs/tools/security/gnupg/` and when I last updated the nixpkgs input in my user profile flake.

### Notify maintainers
@fpletz @vrthra

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.20220822.5252708`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188228
