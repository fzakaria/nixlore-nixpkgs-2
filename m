From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin/update: fix
Date: Tue, 22 Sep 2020 14:01:30 +0000
Message-ID: <98338.r493492689@nixpkgs.nixlore.dev>
In-Reply-To: <98338@nixpkgs.nixlore.dev>
References: <98338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98338#pullrequestreview-493492689
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mozilla.asc in 2b44f5640bf07a14dcb8c0dd5b8c410f205a4f09 matches:
```
pub   rsa4096/61B7B526D98F0353 2015-07-17 [SC]
      Key fingerprint = 14F2 6682 D091 6CDD 81E3  7B6D 61B7 B526 D98F 0353
uid                 [ unknown] Mozilla Software Releases <release@mozilla.com>
sub   rsa4096/F1A6668FBB7D572E 2019-05-30 [S] [expires: 2021-05-29]
```
Btw, `gpgv` can use the keyring directly as long as its not armored.
```
$ gpg -o mozilla.gpg --dearmor mozilla.asc
$ gpgv --keyring=$(pwd)/mozilla.gpg SHA256SUMS.asc SHA256SUMS
gpgv: Signature made Mon 31 Aug 2020 10:59:13 PM CEST
gpgv:                using RSA key 097B313077AE62A02F84DA4DF1A6668FBB7D572E
gpgv: Good signature from "Mozilla Software Releases <release@mozilla.com>"

```
