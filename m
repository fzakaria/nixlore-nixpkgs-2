From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gpgme.dev`: output of `gpgme-config --version` contains "-unknown" suffix.
Date: Thu, 16 Jun 2022 10:28:40 +0000
Message-ID: <177864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177864
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm packaging [seahorse-nautilus](https://gitlab.gnome.org/GNOME/seahorse-nautilus) as an extension of `nautilus`, which needs `gpgme.dev`  
because the [gpg_check_version.py](https://gitlab.gnome.org/GNOME/seahorse-nautilus/-/blob/master/meson/gpg_check_version.py) will run `gpgme-config --version` and parse the output,  
and only the `dev` sub derivation contains that binary.

I noticed the output of `gpgme-config --version` is `1.17.1-unknown`,  
which will fail in `gpg_check_version.py` because of the suffix "-unknown".  

I also check out the version string in an ArchLinux container, it prints the `1.17.1`.

After digging into the source code, I confirm that the problem occurs in:  
[https://github.com/gpg/gpgme/blob/gpgme-1.15.1/autogen.sh#L269=](https://github.com/gpg/gpgme/blob/gpgme-1.15.1/autogen.sh#L269=)

So here is my simple patch:

`````patch
diff --git a/autogen.sh b/autogen.sh
index 9b361581..d5cccd2a 100755
--- a/autogen.sh
+++ b/autogen.sh
@@ -266,7 +266,7 @@ if [ "$myhost" = "find-version" ]; then
     else
       ingit=no
       beta=yes
-      tmp="-unknown"
+      tmp=""
       rev="0000000"
       rvd="0"
     fi
`````

### Steps To Reproduce

Steps to reproduce the behavior:

1. `nix shell nixpkgs#gpgme.dev`
2. `gpgme-config --version`
3. The output of mine is `1.17.1-unknown`.

### Notify maintainers

maintainers block is empty : (  
I will open a PR for it : )

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
~
at 18:21:26 fsh ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.11.336340.2ebb6c1e5ae"`
 - channels(vanilla): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177864
