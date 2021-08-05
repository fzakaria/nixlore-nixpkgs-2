From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (luksroot.nix) Provide a way to override the passphrase prompt
Date: Thu, 05 Aug 2021 19:05:00 +0000
Message-ID: <132669.c893712463@nixpkgs.nixlore.dev>
In-Reply-To: <132669@nixpkgs.nixlore.dev>
References: <132669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132669#issuecomment-893712463
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Draft pull request created: https://github.com/NixOS/nixpkgs/pull/132810

To test it: apply my code, then set:
```
boot.initrd.luks.devices.<name>.deviceDisplayName = "whatever";
```
After a rebuild, your boot prompt should now say:
```
Passphrase for whatever: 
```
I'd appreciate:
1) Any complaints about the name of the option I added (`boot.initrd.luks.devices.<name>.deviceDisplayName`)
2) Anyone with a GPG card or Yubikey who wants to help me test the scenarios I outlined.

Meanwhile I'll keep testing it myself and updating the PR with any bugs.
