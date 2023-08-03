From: "jsirois" <jsirois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.pex vendoring fails
Date: Thu, 03 Aug 2023 16:53:15 +0000
Message-ID: <246448.c1664319870@nixpkgs.nixlore.dev>
In-Reply-To: <246448@nixpkgs.nixlore.dev>
References: <246448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246448#issuecomment-1664319870
X-GitHub-Login: jsirois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this works perfectly fine in nixos (N.B.: I 1st used the vanilla image which is _not_ sandboxed and everything worked fine; so I went through a bit of extra effort below to enable sandboxing in the image and prove it out to see if the sandboxing behavior was relevant to repro):
```
$ docker run --rm -it --privileged -v $PWD/nix.conf:/etc/nix/nix.conf nixos/nix
bash-5.1# cat /etc/nix/nix.conf
build-users-group = nixbld
sandbox = true
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=

bash-5.1# nix-channel --update
unpacking channels...
bash-5.1# nix-env --install --attr nixpkgs.nix-info
installing 'nix-info'
these 15 paths will be fetched (10.54 MiB download, 46.68 MiB unpacked):
  /nix/store/jhgjl8i6bpf156904f3dimzbdms9qkqb-acl-2.3.1
  /nix/store/0pw2hzr37sw46l5cadw4qb7aw3zxqlbn-attr-2.5.1
  /nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15
  /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3
  /nix/store/w34ybgxqmq1wr8wq9igf000ysb8rr7g5-findutils-4.9.0
  /nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib
  /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc
  /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8
  /nix/store/ivzg9hiq88a8zgf6kfp7hsmbbw4s3bxr-gmp-with-cxx-6.2.1
  /nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11
  /nix/store/a9mxddm4a5p4kp84vys4n2nrmwqgk7kr-libidn2-2.3.4
  /nix/store/ic9wnagwh22yhqh3lcdlnv5m178w6f0f-libunistring-1.1
  /nix/store/sr8iirgqnzi8z88lzdy22cm0c28vxjif-nix-info
  /nix/store/jrcj27qywmj1fh9bjrkx1aacs4a5n249-pcre2-10.42
  /nix/store/2y9zl8ky5ac28ali6ly1zfz11d4fq48b-xgcc-12.3.0-libgcc
copying path '/nix/store/2y9zl8ky5ac28ali6ly1zfz11d4fq48b-xgcc-12.3.0-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/ic9wnagwh22yhqh3lcdlnv5m178w6f0f-libunistring-1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/a9mxddm4a5p4kp84vys4n2nrmwqgk7kr-libidn2-2.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8' from 'https://cache.nixos.org'...
copying path '/nix/store/0pw2hzr37sw46l5cadw4qb7aw3zxqlbn-attr-2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jrcj27qywmj1fh9bjrkx1aacs4a5n249-pcre2-10.42' from 'https://cache.nixos.org'...
copying path '/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15' from 'https://cache.nixos.org'...
copying path '/nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/jhgjl8i6bpf156904f3dimzbdms9qkqb-acl-2.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11' from 'https://cache.nixos.org'...
copying path '/nix/store/ivzg9hiq88a8zgf6kfp7hsmbbw4s3bxr-gmp-with-cxx-6.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3' from 'https://cache.nixos.org'...
copying path '/nix/store/w34ybgxqmq1wr8wq9igf000ysb8rr7g5-findutils-4.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sr8iirgqnzi8z88lzdy22cm0c28vxjif-nix-info' from 'https://cache.nixos.org'...
building '/nix/store/w9k1d4qnfbwm8vbhk6b18b2shpr9sr32-user-environment.drv'...
bash-5.1# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.1-microsoft-standard-WSL2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

bash-5.1# nix-env --install --attr nixpkgs.python3.pkgs.pex
installing 'python3.10-pex-2.1.137'
these 13 paths will be fetched (37.69 MiB download, 115.87 MiB unpacked):
  /nix/store/k0r87f1hh9bxf6s2vkkkrrlwfkxsn1jx-expat-2.5.0
  /nix/store/ad8ivr9pkzw1w01mvq88q3ra601zpd6c-gdbm-1.23
  /nix/store/9w5faa08asvglqhywg43nrz2vh0asfn0-libffi-3.4.4
  /nix/store/nhnxylvmaisx7pw8pyyx3a8cq93xanpx-libxcrypt-4.4.36
  /nix/store/q3lnkq87ckh490dplz1rg8l90xnp3h25-mailcap-2.1.53
  /nix/store/9gyhjdryy7g26frwsxsbs0gdffjbaxr4-ncurses-6.4
  /nix/store/fvzc0n5c4r13mpqv5jrq0vkjw7r5jndn-openssl-3.0.9
  /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12
  /nix/store/hsjy0mbj4j7kyd0ycsrfadlp6r367inf-python3.10-pex-2.1.137
  /nix/store/mklyrxivl9ij7wnwd2hjxg1yq55ng50f-python3.10-pex-2.1.137-dist
  /nix/store/iddgks1c4nd16vm50pfxj0ivlm4awl1k-readline-8.2p1
  /nix/store/fr2hlcmhwwbrxyzidbmgsam8b6nd7lr1-sqlite-3.42.0
  /nix/store/hwdckdgh3y73qravhmx7dmkv825zbipi-tzdata-2023c
copying path '/nix/store/mklyrxivl9ij7wnwd2hjxg1yq55ng50f-python3.10-pex-2.1.137-dist' from 'https://cache.nixos.org'...
copying path '/nix/store/q3lnkq87ckh490dplz1rg8l90xnp3h25-mailcap-2.1.53' from 'https://cache.nixos.org'...
copying path '/nix/store/hwdckdgh3y73qravhmx7dmkv825zbipi-tzdata-2023c' from 'https://cache.nixos.org'...
copying path '/nix/store/k0r87f1hh9bxf6s2vkkkrrlwfkxsn1jx-expat-2.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ad8ivr9pkzw1w01mvq88q3ra601zpd6c-gdbm-1.23' from 'https://cache.nixos.org'...
copying path '/nix/store/9w5faa08asvglqhywg43nrz2vh0asfn0-libffi-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/nhnxylvmaisx7pw8pyyx3a8cq93xanpx-libxcrypt-4.4.36' from 'https://cache.nixos.org'...
copying path '/nix/store/9gyhjdryy7g26frwsxsbs0gdffjbaxr4-ncurses-6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/fvzc0n5c4r13mpqv5jrq0vkjw7r5jndn-openssl-3.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/fr2hlcmhwwbrxyzidbmgsam8b6nd7lr1-sqlite-3.42.0' from 'https://cache.nixos.org'...
copying path '/nix/store/iddgks1c4nd16vm50pfxj0ivlm4awl1k-readline-8.2p1' from 'https://cache.nixos.org'...
copying path '/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12' from 'https://cache.nixos.org'...
copying path '/nix/store/hsjy0mbj4j7kyd0ycsrfadlp6r367inf-python3.10-pex-2.1.137' from 'https://cache.nixos.org'...
building '/nix/store/hqamfiyffssr6a5b1rl2ibkrin40dxkc-user-environment.drv'...
bash-5.1# pex3 lock create cowsay --indent 2 -o lock.json
running egg_info
writing cowsay.egg-info/PKG-INFO
writing dependency_links to cowsay.egg-info/dependency_links.txt
writing entry points to cowsay.egg-info/entry_points.txt
writing top-level names to cowsay.egg-info/top_level.txt
reading manifest file 'cowsay.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'cowsay.egg-info/SOURCES.txt'
running dist_info
creating /tmp/tmpu6z7uizz/build/cowsay.egg-info
writing /tmp/tmpu6z7uizz/build/cowsay.egg-info/PKG-INFO
writing dependency_links to /tmp/tmpu6z7uizz/build/cowsay.egg-info/dependency_links.txt
writing entry points to /tmp/tmpu6z7uizz/build/cowsay.egg-info/entry_points.txt
writing top-level names to /tmp/tmpu6z7uizz/build/cowsay.egg-info/top_level.txt
writing manifest file '/tmp/tmpu6z7uizz/build/cowsay.egg-info/SOURCES.txt'
reading manifest file '/tmp/tmpu6z7uizz/build/cowsay.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file '/tmp/tmpu6z7uizz/build/cowsay.egg-info/SOURCES.txt'
creating '/tmp/tmpu6z7uizz/build/cowsay.dist-info'
adding license file "LICENSE.txt" (matched pattern "LICEN[CS]E*")
bash-5.1# cat lock.json
{
  "allow_builds": true,
  "allow_prereleases": false,
  "allow_wheels": true,
  "build_isolation": true,
  "constraints": [],
  "locked_resolves": [
    {
      "locked_requirements": [
        {
          "artifacts": [
            {
              "algorithm": "sha256",
              "hash": "c00e02444f5bc7332826686bd44d963caabbaba9a804a63153822edce62bbbf3",
              "url": "https://files.pythonhosted.org/packages/6b/b8/9f497fd045d74fe21d91cbe8debae0b451229989e35b539d218547d79fc6/cowsay-5.0.tar.gz"
            }
          ],
          "project_name": "cowsay",
          "requires_dists": [],
          "requires_python": null,
          "version": "5.0"
        }
      ],
      "platform_tag": [
        "cp310",
        "cp310",
        "manylinux_2_37_x86_64"
      ]
    }
  ],
  "path_mappings": {},
  "pex_version": "2.1.137",
  "pip_version": "20.3.4-patched",
  "prefer_older_binary": false,
  "requirements": [
    "cowsay"
  ],
  "requires_python": [],
  "resolver_version": "pip-legacy-resolver",
  "style": "strict",
  "target_systems": [],
  "transitive": true,
  "use_pep517": null
}
bash-5.1# pex --lock lock.json cowsay -c cowsay -- 'Moo!'
  ____
| Moo! |
  ====
    \
     \
       ^__^
       (oo)\_______
       (__)\       )\/\
           ||----w |
           ||     ||
bash-5.1# pex --lock lock.json cowsay -c cowsay -o cowsay.pex
bash-5.1# pex --lock lock.json cowsay -c cowsay --venv -o cowsay.venv.pex
bash-5.1# ./cowsay.pex 'Moo!'
/usr/bin/env: 'python3.10': No such file or directory
bash-5.1# nix-env --install --attr nixpkgs.python3.pkgs.python
installing 'python3-3.10.12'
this path will be fetched (9.56 MiB download, 11.25 MiB unpacked):
  /nix/store/6vrgaf4xxy89jc8zxi3s1w23cizkk12p-python3-3.10.12-debug
copying path '/nix/store/6vrgaf4xxy89jc8zxi3s1w23cizkk12p-python3-3.10.12-debug' from 'https://cache.nixos.org'...
building '/nix/store/13iind9c62lvlfcmpj22yg4qfsjbd2dy-user-environment.drv'...
bash-5.1# ./cowsay.pex 'Moo!'
  ____
| Moo! |
  ====
    \
     \
       ^__^
       (oo)\_______
       (__)\       )\/\
           ||----w |
           ||     ||
bash-5.1# ./cowsay.venv.pex 'Moo!'
  ____
| Moo! |
  ====
    \
     \
       ^__^
       (oo)\_______
       (__)\       )\/\
           ||----w |
           ||     ||
bash-5.1#
```

So I'll try to repro using `nix shell ...`.
