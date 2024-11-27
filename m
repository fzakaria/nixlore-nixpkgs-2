From: "hannesg" <hannesg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Collabora Online Development Edition & Nextcloud support
Date: Wed, 27 Nov 2024 00:17:22 +0000
Message-ID: <218878.c2502323923@nixpkgs.nixlore.dev>
In-Reply-To: <218878@nixpkgs.nixlore.dev>
References: <218878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218878#issuecomment-2502323923
X-GitHub-Login: hannesg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More findings:

I obtained a system trace and the last thing collabora does before failing to print is trying to access "/var/lib/cool/systemplate/lo/unorc" which does not exist. The directory "/var/lib/cool/systemplate/lo" just contains a symlink called "lo" pointing to "../../../../lo" . I tried to figure out where this file is created and it should come from the `coolwsd-systemplate-setup.service` systemd unit. The underlying script is can be seen [here](https://github.com/CollaboraOnline/online/blob/master/coolwsd-systemplate-setup) and it looks like it would be really hard to get it running in nixos.

Indeed, I enabled bash `-x` logging and found this:

```
Nov 27 00:51:44 granogayo bash[3473]: + mkdir -p /var/lib/cool/systemplate/lo
Nov 27 00:51:44 granogayo bash[3473]: + for path in $INSTDIR $INSTDIR_LOGICAL
Nov 27 00:51:44 granogayo bash[3534]: ++ dirname /var/lib/cool/systemplate//nix/store/qrxilbwcli3jq63sz8j20agsvsnpmlx4-libreoffice-24.04.5-4/lib/collaboraoffice
Nov 27 00:51:44 granogayo bash[3473]: + INSTDIR_PARENT=/var/lib/cool/systemplate//nix/store/qrxilbwcli3jq63sz8j20agsvsnpmlx4-libreoffice-24.04.5-4/lib
Nov 27 00:51:44 granogayo bash[3473]: + mkdir -p /var/lib/cool/systemplate//nix/store/qrxilbwcli3jq63sz8j20agsvsnpmlx4-libreoffice-24.04.5-4/lib
Nov 27 00:51:44 granogayo bash[3536]: ++ realpath --relative-to=/var/lib/cool/systemplate//nix/store/qrxilbwcli3jq63sz8j20agsvsnpmlx4-libreoffice-24.04.5-4/lib /var/lib/cool/systemplate/lo
Nov 27 00:51:44 granogayo bash[3473]: + ln -f -s ../../../../lo /var/lib/cool/systemplate//nix/store/qrxilbwcli3jq63sz8j20agsvsnpmlx4-libreoffice-24.04.5-4/lib/collaboraoffice
Nov 27 00:51:44 granogayo bash[3473]: + for path in $INSTDIR $INSTDIR_LOGICAL
Nov 27 00:51:44 granogayo bash[3538]: ++ dirname /var/lib/cool/systemplate//nix/store/qrxilbwcli3jq63sz8j20agsvsnpmlx4-libreoffice-24.04.5-4/lib/collaboraoffice
Nov 27 00:51:44 granogayo bash[3473]: + INSTDIR_PARENT=/var/lib/cool/systemplate//nix/store/qrxilbwcli3jq63sz8j20agsvsnpmlx4-libreoffice-24.04.5-4/lib
Nov 27 00:51:44 granogayo bash[3473]: + mkdir -p /var/lib/cool/systemplate//nix/store/qrxilbwcli3jq63sz8j20agsvsnpmlx4-libreoffice-24.04.5-4/lib
Nov 27 00:51:44 granogayo bash[3540]: ++ realpath --relative-to=/var/lib/cool/systemplate//nix/store/qrxilbwcli3jq63sz8j20agsvsnpmlx4-libreoffice-24.04.5-4/lib /var/lib/cool/systemplate/lo
Nov 27 00:51:44 granogayo bash[3473]: + ln -f -s ../../../../lo /var/lib/cool/systemplate//nix/store/qrxilbwcli3jq63sz8j20agsvsnpmlx4-libreoffice-24.04.5-4/lib/collaboraoffice
```

The script creates the symlink twice. The second time, it figures out that the name is a directory and creates a file inside the directory instead of the file itself.
