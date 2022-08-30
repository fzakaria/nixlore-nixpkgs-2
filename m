From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg 2.3.x update broke smartcard (Yubikey) support on Darwin
Date: Tue, 30 Aug 2022 08:17:00 +0000
Message-ID: <155629.c1231318392@nixpkgs.nixlore.dev>
In-Reply-To: <155629@nixpkgs.nixlore.dev>
References: <155629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155629#issuecomment-1231318392
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this new issue is related to `disable-ccid`. I'm on Linux and `2.3.6` works without issues (I don't have `disable-ccid`), however when upgrading to `2.3.7` it is broken.

I don't get any errors/warnings when running `gpg --card-status`. But the card is not properly recognized:

**2.3.6**
```
$ gpg --card-status
Reader ...........: 1050:0407:X:0
Application ID ...: <REMOVED>
Application type .: OpenPGP
Version ..........: 3.4
Manufacturer .....: Yubico
Serial number ....: <REMOVED>
Name of cardholder: <REMOVED>
Language prefs ...: en
Salutation .......: 
URL of public key : <REMOVED>
Login data .......: <REMOVED>
Signature PIN ....: not forced
Key attributes ...: ed25519 cv25519 ed25519
Max. PIN lengths .: 127 127 127
PIN retry counter : 3 0 3
Signature counter : 114
KDF setting ......: on
UIF setting ......: Sign=off Decrypt=off Auth=off
Signature key ....: <REMOVED>
Encryption key....: <REMOVED>
Authentication key: <REMOVED>
General key info..: <REMOVED>
```
**2.3.7**
```
$ gpg --card-status
Reader ...........: 1050:0407:X:0
Application ID ...: <REMOVED>
Application type .: OpenPGP
Version ..........: 1.0
Manufacturer .....: ?
Serial number ....: <REMOVED>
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
Edit, link other related issue:
#188228
