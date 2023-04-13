From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `upgrading 'solaar-1.1.5' to 'solaar-1.1.8'` breaks user profile `error: this derivation has bad 'meta.outputsToInstall' `
Date: Thu, 13 Apr 2023 09:55:03 +0000
Message-ID: <225900.c1506682681@nixpkgs.nixlore.dev>
In-Reply-To: <225900@nixpkgs.nixlore.dev>
References: <225900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225900#issuecomment-1506682681
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I did is iterate trough all my packages with:
```bash
for package in $(nix-env -q  | sed -nE "s/(.*)-([0-9].*)/\1/p"); do
    echo "Testing $package ..."
    nix-env -u "$package"
    if [[ $? != 0 ]]; then
        echo "$package is broken"
    fi
done
```
![image](https://user-images.githubusercontent.com/204514/231722528-8b721100-01c5-4640-829f-b1b731ebad5b.png)

I have reverted to a working profile `255` and isolated the problem:
```console
brodul:scripts/ $ nix-env -u sops                                                                                                                                                
these 10 paths will be fetched (10.76 MiB download, 57.41 MiB unpacked):
  /nix/store/66hc282zl28zfr8727i681vz23bqwp16-coreutils-8.31
  /nix/store/ainx5scr4w8j3kys185pmlrci44yfgpj-acl-2.2.53
  /nix/store/c27slxiaq4q2gbyzscph45p29b5v227c-ncurses-6.2
  /nix/store/ci7lqy2gfjips0f8l24rdl0nvwmrzf1c-libxml2-2.9.10-py
  /nix/store/dj8z763b819vavwl6pl0ns6cfdxfp700-readline-6.3p08
  /nix/store/hin844q7qbzlml9fv9am4n9jrk702kmi-solaar-1.1.5-udev
  /nix/store/l7qqqls96q6x7wgvii6p0chin5ni74yz-python-2.7.18
  /nix/store/n0k4c4jm4ippmz462z5sr8xvzwvlk7fj-attr-2.4.48
  /nix/store/q62slkpdgs7m70hywlpwd8i6lc9g1wr5-gdbm-1.18.1
  /nix/store/ss938m64zp5xacp50hxi8g9vlh864b0b-db-5.3.28
brodul:scripts/ $ nix-env -u poetry                                                                                                                                              
these 10 paths will be fetched (10.76 MiB download, 57.41 MiB unpacked):
  /nix/store/66hc282zl28zfr8727i681vz23bqwp16-coreutils-8.31
  /nix/store/ainx5scr4w8j3kys185pmlrci44yfgpj-acl-2.2.53
  /nix/store/c27slxiaq4q2gbyzscph45p29b5v227c-ncurses-6.2
  /nix/store/ci7lqy2gfjips0f8l24rdl0nvwmrzf1c-libxml2-2.9.10-py
  /nix/store/dj8z763b819vavwl6pl0ns6cfdxfp700-readline-6.3p08
  /nix/store/hin844q7qbzlml9fv9am4n9jrk702kmi-solaar-1.1.5-udev
  /nix/store/l7qqqls96q6x7wgvii6p0chin5ni74yz-python-2.7.18
  /nix/store/n0k4c4jm4ippmz462z5sr8xvzwvlk7fj-attr-2.4.48
  /nix/store/q62slkpdgs7m70hywlpwd8i6lc9g1wr5-gdbm-1.18.1
  /nix/store/ss938m64zp5xacp50hxi8g9vlh864b0b-db-5.3.28
brodul:scripts/ $ nix-env -u solaar                                                                                                                                              
upgrading 'solaar-1.1.5' to 'solaar-1.1.8'
these 9 paths will be fetched (10.76 MiB download, 57.41 MiB unpacked):
  /nix/store/66hc282zl28zfr8727i681vz23bqwp16-coreutils-8.31
  /nix/store/ainx5scr4w8j3kys185pmlrci44yfgpj-acl-2.2.53
  /nix/store/c27slxiaq4q2gbyzscph45p29b5v227c-ncurses-6.2
  /nix/store/ci7lqy2gfjips0f8l24rdl0nvwmrzf1c-libxml2-2.9.10-py
  /nix/store/dj8z763b819vavwl6pl0ns6cfdxfp700-readline-6.3p08
  /nix/store/l7qqqls96q6x7wgvii6p0chin5ni74yz-python-2.7.18
  /nix/store/n0k4c4jm4ippmz462z5sr8xvzwvlk7fj-attr-2.4.48
  /nix/store/q62slkpdgs7m70hywlpwd8i6lc9g1wr5-gdbm-1.18.1
  /nix/store/ss938m64zp5xacp50hxi8g9vlh864b0b-db-5.3.28
building '/nix/store/bjfjw1qskamqzd49rkybpb1y2hsjylbn-user-environment.drv'...
brodul:scripts/ $ nix-env -u poetry                                                                                                                                              these 9 paths will be fetched (10.76 MiB download, 57.41 MiB unpacked):
  /nix/store/66hc282zl28zfr8727i681vz23bqwp16-coreutils-8.31
  /nix/store/ainx5scr4w8j3kys185pmlrci44yfgpj-acl-2.2.53
  /nix/store/c27slxiaq4q2gbyzscph45p29b5v227c-ncurses-6.2
  /nix/store/ci7lqy2gfjips0f8l24rdl0nvwmrzf1c-libxml2-2.9.10-py
  /nix/store/dj8z763b819vavwl6pl0ns6cfdxfp700-readline-6.3p08
  /nix/store/l7qqqls96q6x7wgvii6p0chin5ni74yz-python-2.7.18
  /nix/store/n0k4c4jm4ippmz462z5sr8xvzwvlk7fj-attr-2.4.48
  /nix/store/q62slkpdgs7m70hywlpwd8i6lc9g1wr5-gdbm-1.18.1
  /nix/store/ss938m64zp5xacp50hxi8g9vlh864b0b-db-5.3.28
error: this derivation has bad 'meta.outputsToInstall'
```

I would conclude that `upgrading 'solaar-1.1.5' to 'solaar-1.1.8'` breaks my users profile. 

**UPDATE: I have updated issue description.**
