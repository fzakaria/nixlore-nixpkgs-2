From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patool: fix the non-use of hard-coded binary
Date: Sat, 20 Nov 2021 18:12:44 +0000
Message-ID: <145130.c974689661@nixpkgs.nixlore.dev>
In-Reply-To: <145130@nixpkgs.nixlore.dev>
References: <145130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145130#issuecomment-974689661
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR, patool still complains that gzip is missing:
```
$  PATH= /nix/store/4hpn3lyasli5hdin3nk5a28vn6qaf2n3-python3.9-patool-1.12/bin/patool formats
Archive programs of patool 1.12
Archive programs are searched in the following directories:
/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/bin:/nix/store/4hpn3lyasli5hdin3nk5a28vn6qaf2n3-python3.9-patool-1.12/bin

7z files:
       list: - (no program found; install 7z, 7za or 7zr)
    extract: - (no program found; install 7z, 7za or 7zr)
       test: - (no program found; install 7z, 7za or 7zr)
     create: - (no program found; install 7z, 7za or 7zr)
ace files:
       list: - (no program found; install unace)
    extract: - (no program found; install unace)
       test: - (no program found; install unace)
     create: - (not supported)
adf files:
       list: - (no program found; install unadf)
    extract: - (no program found; install unadf)
       test: - (no program found; install unadf)
     create: - (not supported)
alzip files:
       list: - (no program found; install unalz)
    extract: - (no program found; install unalz)
       test: - (no program found; install unalz)
     create: - (not supported)
ape files:
       list: py_echo 
    extract: - (no program found; install mac)
       test: - (no program found; install mac)
     create: - (no program found; install mac)
ar files:
       list: - (no program found; install ar)
    extract: - (no program found; install ar)
       test: - (no program found; install ar)
     create: - (no program found; install ar)
arc files:
       list: - (no program found; install arc)
    extract: - (no program found; install arc)
       test: - (no program found; install arc)
     create: - (no program found; install arc)
arj files:
       list: - (no program found; install arj)
    extract: - (no program found; install arj)
       test: - (no program found; install arj)
     create: - (no program found; install arj)
bzip2 files:
       list: - (no program found; install 7z or 7za)
    extract: py_bz2 
       test: - (no program found; install 7z or 7za)
     create: py_bz2 
cab files:
       list: - (no program found; install cabextract or 7z)
    extract: - (no program found; install cabextract or 7z)
       test: - (no program found; install cabextract or 7z)
     create: - (no program found; install lcab)
chm files:
       list: - (not supported)
    extract: - (no program found; install archmage or extract_chmLib)
       test: - (no program found; install archmage)
     create: - (not supported)
compress files:
       list: py_echo 
    extract: - (no program found; install gzip, 7z, 7za or uncompress.real)
       test: - (no program found; install gzip, 7z or 7za)
     create: - (no program found; install compress)
cpio files:
       list: - (no program found; install cpio, bsdcpio or 7z)
    extract: - (no program found; install cpio, bsdcpio or 7z)
       test: - (no program found; install cpio, bsdcpio or 7z)
     create: - (no program found; install cpio or bsdcpio)
deb files:
       list: - (no program found; install dpkg-deb or 7z)
    extract: - (no program found; install dpkg-deb or 7z)
       test: - (no program found; install dpkg-deb or 7z)
     create: - (not supported)
dms files:
       list: - (no program found; install xdms)
    extract: - (no program found; install xdms)
       test: - (no program found; install xdms)
     create: - (not supported)
flac files:
       list: py_echo 
    extract: - (no program found; install flac)
       test: - (no program found; install flac)
     create: - (no program found; install flac)
gzip files:
       list: - (no program found; install 7z, 7za, pigz or gzip)
    extract: py_gzip 
       test: - (no program found; install 7z, 7za, pigz or gzip)
     create: py_gzip 
iso files:
       list: - (no program found; install 7z or isoinfo)
    extract: - (no program found; install 7z)
       test: - (no program found; install 7z)
     create: - (no program found; install genisoimage)
lrzip files:
       list: py_echo 
    extract: - (no program found; install lrzip)
       test: - (no program found; install lrzip)
     create: - (no program found; install lrzip)
lzh files:
       list: - (no program found; install lha)
    extract: - (no program found; install lha)
       test: - (no program found; install lha)
     create: - (no program found; install lha)
lzip files:
       list: py_echo 
    extract: - (no program found; install plzip, lzip, clzip or pdlzip)
       test: - (no program found; install plzip, lzip, clzip or pdlzip)
     create: - (no program found; install plzip, lzip, clzip or pdlzip)
lzma files:
       list: py_echo 
    extract: py_lzma 
       test: - (no program found; install 7z, lzma or xz)
     create: py_lzma 
lzop files:
       list: - (no program found; install lzop)
    extract: - (no program found; install lzop)
       test: - (no program found; install lzop)
     create: - (no program found; install lzop)
rar files:
       list: - (no program found; install rar)
    extract: - (no program found; install rar)
       test: - (no program found; install rar)
     create: - (no program found; install rar)
rpm files:
       list: - (no program found; install rpm, 7z or 7za)
    extract: - (no program found; install rpm2cpio or 7z)
       test: - (no program found; install rpm or 7z)
     create: - (not supported)
rzip files:
       list: py_echo 
    extract: - (no program found; install rzip)
       test: - (not supported)
     create: - (no program found; install rzip)
shar files:
       list: - (not supported)
    extract: - (no program found; install unshar)
       test: - (not supported)
     create: - (no program found; install shar)
shn files:
       list: py_echo 
    extract: - (no program found; install shorten)
       test: - (not supported)
     create: - (no program found; install shorten)
tar files:
       list: py_tarfile 
    extract: py_tarfile 
       test: py_tarfile 
     create: py_tarfile 
vhd files:
       list: - (no program found; install 7z)
    extract: - (no program found; install 7z)
       test: - (no program found; install 7z)
     create: - (not supported)
xz files:
       list: - (no program found; install xz or 7z)
    extract: py_lzma 
       test: - (no program found; install xz or 7z)
     create: py_lzma 
zip files:
       list: py_zipfile 
    extract: py_zipfile 
       test: py_zipfile 
     create: py_zipfile 
zoo files:
       list: - (no program found; install zoo)
    extract: - (no program found; install zoo)
       test: - (no program found; install zoo)
     create: - (no program found; install zoo)
zpaq files:
       list: - (no program found; install zpaq)
    extract: - (no program found; install zpaq)
       test: - (no program found; install zpaq)
     create: - (no program found; install zpaq)
```
