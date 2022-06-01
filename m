From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bootstrap-tools in libidn2's closure
Date: Wed, 01 Jun 2022 05:35:06 +0000
Message-ID: <175693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175693
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
libidn2 package has the bootstrap-tools package in it's closure for some reason.
```bash
$ nix why-depends /nix/store/c56lvnhbyb9pf5p7c7qfj7ki8b3r0dqv-netdata-1.32.1 /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools
/nix/store/c56lvnhbyb9pf5p7c7qfj7ki8b3r0dqv-netdata-1.32.1
└───/nix/store/rdsmqcan6ws916mkqcqx92qdj0514680-libidn2-2.3.2-dev
    └───/nix/store/82jnccxb8djlhgzwb87d3jk01awaw9kb-libidn2-2.3.2-bin
        └───/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools
```
```bash
$ nix path-info -shr /nix/store/c56lvnhbyb9pf5p7c7qfj7ki8b3r0dqv-netdata-1.32.1 | LC_ALL=C sort -k2 -hr | head
/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools                      126.5M
/nix/store/hpppiam2slc5x9jbf7g67051bygf0bzi-perl-5.34.1                           52.9M
/nix/store/c56lvnhbyb9pf5p7c7qfj7ki8b3r0dqv-netdata-1.32.1                        31.1M
/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210                        29.2M
/nix/store/c2785a9h9138impj7wjk16g6md0wg2p1-netdata-go.d.plugin-0.31.0            27.6M
/nix/store/j3jkxwyidvqyzm6pfsscgga9rzqqh9yk-freeipmi-1.6.9                        13.8M
/nix/store/d86ic2p5ym09zrh8h06px677bifah21s-file-5.41                              7.2M
/nix/store/g9x3cm8wdmpm86pyiff6arx8skmdwkn7-gcc-11.3.0-lib                         6.1M
/nix/store/8jj82lv4a1wd2vlvf0ppk3vxnqg619j8-util-linux-minimal-2.37.4-bin          6.1M
/nix/store/sysqj1krpfqw1mjph9x7i5sniw07rn24-shadow-4.11.1                          4.0M
```
### Expected behavior
No bootstrap-tools in system closure unless really needed.

### Additional context
Something happened with libidn2 between 437e1f69be786bfbd06a611530bbd2fac6af1d35 and 500a8ffd96962c672a08ba39e6a783234d907591.

https://hydra.nixos.org/build/111559400#tabs-details
https://hydra.nixos.org/build/112044947#tabs-details

### Notify maintainers

@fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.41, NixOS, 22.11 (Raccoon), 22.11.20220526.83658b2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/store/ny7x54058ki7k1d3ny0jx5h6kw926mxv-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175693
