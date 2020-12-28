From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 00:13:17 +0000
Message-ID: <107768.c751532803@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751532803
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> APFS accepts only valid UTF-8 encoded filenames for creation

https://developer.apple.com/library/archive/documentation/FileManagement/Conceptual/APFS_Guide/FAQ/FAQ.html

```
[root@Petunia:/tmp]# zfs create -o mountpoint=legacy -o utf8only=on tank/local/junk-nixpkgs-107768

[root@Petunia:/tmp]# mount -t zfs tank/local/junk-nixpkgs-107768 /tmp/nixpkgs-107768/

[root@Petunia:/tmp]# cd nixpkgs-107768/

[root@Petunia:/tmp/nixpkgs-107768]# curl -L https://github.com/scop/bash-completion/archive/2.11.zip > 2.11.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --100   123  100   123    0     0    976      0 --:--:-- --:--:-- --:--:--   984
  0     0    0     0    0     0      0      0 --:--:-- --100  794k    0  794k    0     0  1316k      0 --:--:-- --:--:-- --:--:-- 3408k

[root@Petunia:/tmp/nixpkgs-107768]# sha256sum ./2.11.zip 5094faa20a2dc2dd36ffc4ed22a75020dbfbe6488319ef3dbd1e1afd0c932594  ./2.11.zip

[root@Petunia:/tmp/nixpkgs-107768]# nix-shell -p unzip

[nix-shell:/tmp/nixpkgs-107768]# unzip ./2.11.zip
Archive:  ./2.11.zip
b12639a6becec13a0a2c06173ba40fb3bbe972e1

[...snip...]

 extracting: bash-completion-2.11/test/fixtures/_get_cword/?????
```
