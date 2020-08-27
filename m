From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Thu, 27 Aug 2020 09:09:52 +0000
Message-ID: <95888.rc478271625@nixpkgs.nixlore.dev>
In-Reply-To: <95888.rc476291750@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.rc476291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r478271625
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -1,35 +1,30 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "177rcf1klcxsp6x9cw75cmz3y2izgd1hvi1rb9vc6iz9qx1nmk3v";
> +    sha256 = "0x2kvp95ld0yii93z9i0k9sknfx7jkgy4rkw9l369fl7f73ghsiq";
>    };
>  
> -  buildInputs = [ python ];
> +  nativeBuildInputs = [ autoreconfHook ];
> +  propagatedBuildInputs = [ python3 docker ] ++ (with python3Packages; [ lark-parser requests ]);

@danieldk Many thanks! I learned a lot this days! Bubblewrap is a great tool for doing sandboxing checks!
So, I wrapped the scripts/binaries and created a bash script for testing the package using `bwrap`. The test creates an image with `ch-grow` and runs an echo test inside, as explained in the Charliecloud tutorial.
```
[bzizou@bart:~/git/nixpkgs]$ pkgs/applications/virtualization/charliecloud/test.sh
Temporary image directory: /tmp/tmp.WDmKkgnJe6
Temporary test directory: /tmp/tmp.uxuBVPFXP3
Testing...
growing: hello
  2 FROM debian:stretch
  4 ARG DEBIAN_FRONTEND='noninteractive'
  5 RUN ['/bin/sh', '-c', 'apt-get update  && apt-get install -y --no-install-recommends apt-utils  && rm -rf /var/lib/apt/lists/*']                                                                                                            
Get:1 http://security.debian.org/debian-security stretch/updates InRelease [53.0 kB]
Ign:2 http://deb.debian.org/debian stretch InRelease            
Get:3 http://deb.debian.org/debian stretch-updates InRelease [93.6 kB]
Get:4 http://security.debian.org/debian-security stretch/updates/main amd64 Packages [558 kB]
Get:5 http://deb.debian.org/debian stretch Release [118 kB]        
Get:6 http://deb.debian.org/debian stretch-updates/main amd64 Packages [2596 B]           
Get:7 http://deb.debian.org/debian stretch Release.gpg [2410 B]               
Get:8 http://deb.debian.org/debian stretch/main amd64 Packages [7080 kB]
Fetched 7907 kB in 6s (1281 kB/s)                                                                                      
Reading package lists... Done
W: No sandbox user '_apt' on the system, can not drop privileges
Reading package lists... Done
Building dependency tree       
Reading state information... Done
The following additional packages will be installed:
  libapt-inst2.0
The following NEW packages will be installed:
  apt-utils libapt-inst2.0
0 upgraded, 2 newly installed, 0 to remove and 0 not upgraded.
Need to get 601 kB of archives.
After this operation, 1603 kB of additional disk space will be used.
Get:1 http://deb.debian.org/debian stretch/main amd64 libapt-inst2.0 amd64 1.4.10 [191 kB]
Get:2 http://deb.debian.org/debian stretch/main amd64 apt-utils amd64 1.4.10 [410 kB]
Fetched 601 kB in 0s (1312 kB/s)
debconf: delaying package configuration, since apt-utils is not installed
Selecting previously unselected package libapt-inst2.0:amd64.
(Reading database ... 6503 files and directories currently installed.)
Preparing to unpack .../libapt-inst2.0_1.4.10_amd64.deb ...
Unpacking libapt-inst2.0:amd64 (1.4.10) ...
Selecting previously unselected package apt-utils.
Preparing to unpack .../apt-utils_1.4.10_amd64.deb ...
Unpacking apt-utils (1.4.10) ...
Setting up libapt-inst2.0:amd64 (1.4.10) ...
Setting up apt-utils (1.4.10) ...
Processing triggers for libc-bin (2.24-11+deb9u4) ...
W: No sandbox user '_apt' on the system, can not drop privileges
done; 3 instructions executed
builder: docker
exporting
adding environment
compressing
-rw-r--r-- 1 bzizou users 44M Aug 27 09:00 /tmp/tmp.WDmKkgnJe6/hello.tar.gz
creating new image /tmp/tmp.WDmKkgnJe6/hello
/tmp/tmp.WDmKkgnJe6/hello unpacked ok
I'm in a container. TEST IS OK!
Cleaning
```
