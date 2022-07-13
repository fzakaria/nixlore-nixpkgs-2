From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running `gh repo view -w` with Firefox as the default browser fails due to missing Firefox dependency.
Date: Wed, 13 Jul 2022 20:51:31 +0000
Message-ID: <181398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181398
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`gh repo view -w` is a command from the official GitHub cli to view one's repository in the default browser. Running the command fails with the following error message printed to the console:
```console
$ gh repo view -w
Opening github.com/mainrs/android-foundation-libraries in your browser.
kf.kio.core: The recently-used.xbel is not an XBEL file, overwriting.
XPCOMGlueLoad error for file /nix/store/5ycdpq00flf3a3i9vmm4f6rn288rq0s6-firefox-102.0.1/lib/firefox/libxul.so:
/nix/store/dijpsp0sw2hrg1hn5gkmkqqn1anr69nw-nss-3.68.4/lib/libnss3.so: version `NSS_3.79' not found (required by /nix/store/5ycdpq00flf3a3i9vmm4f6rn288rq0s6-firefox-102.0.1/lib/firefox/libxul.so)
Couldn't load XPCOM.
```
# Steps to reproduce

- Start PC.
- Open terminal and `cd` into a repository.
- Run `gh repo view -w`.

### Expected behavior
The command would launch Firefox and show my GitHub repository page. I tried it again and the command succeeded this time. Maybe some library wasn't loaded? The only difference between when the error happened and now is that Firefox has been launched already (in my case manually).

### Additional context
`gh`: gh version 2.10.1 (1980-01-01)
`firefox`: 102.0.1 (64-bit)

### Notify maintainers

@lovesegfault @hexa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.52, NixOS, 22.05 (Quokka), 22.05.20220708.71d7a4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(me): `"nixos-21.05.4470.3b422991781, nixos-unstable-21.11pre323695.9aeeb7574fb"`
 - channels(root): `"nixos-21.11.334587.e6377ff3554, nixos-unstable-22.05pre338911.03ec468b140"`
 - nixpkgs: `/nix/store/rk75azx537h33ddmna2hvmb2l4fhw5r0-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181398
