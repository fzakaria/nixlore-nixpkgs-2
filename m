From: "timothee-haudebourg" <timothee-haudebourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Tue, 02 Feb 2021 22:23:58 +0000
Message-ID: <94032.c772049487@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-772049487
X-GitHub-Login: timothee-haudebourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AUR package seems to extract the files directly from the installer instead of executing it:
```
bsdtar x -f ${_installer_binary} -C "${pkgdir}/opt/${_pkgname}"
```
...but I'm not sure how that's supposed to work, since it is not an archive file? when I do it on my side a get an expected:
```
bsdtar: Error opening archive: Unrecognized archive format
```
I think I'm missing something here...
