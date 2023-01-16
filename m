From: "perlinm" <perlinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mathematica 13.2 fails to start
Date: Mon, 16 Jan 2023 17:46:35 +0000
Message-ID: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117
X-GitHub-Login: perlinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing and activating Mathematica 13.2, I can use it *once*, but then if I close it and run `mathematica` from the terminal, it fails to open.

### Steps To Reproduce
1. Install Mathematica 13.2 from the `unstable` channel (this requires first acquiring a Mathematica install file [here](https://wolfram.com/get-upgrade/), and adding it to the nix store with `nix-store --add-fixed sha256 <INSTALL-FILE>`).
3. Run `mathematica`, activate it with an activation key (not publicly available, sorry...).
4. Close Mathematica, try to open it again by running `mathematica` from the terminal.

### Expected behavior
Mathematica should open (and work!).  Note that it *does* work just fine immediately after activation, before it is closed.

### Screenshots
The mathematica startup process gets to here:
![image](https://user-images.githubusercontent.com/567092/212735682-6705f852-c895-4e9c-85af-44c99940a8db.png)
and then opens this popup dialog:
![image](https://user-images.githubusercontent.com/567092/212733358-7cfa5b36-efc4-4211-8384-369cea61f395.png)
If I close the dialog, a new one opens up with different garbage at the bottom (after `The error was:`).  After the fourth dialog, Mathematica just crashes and prints the following to the terminal (from which I ran `mathematica`):
```
/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/Executables/.mathematica-wrapped: line 154: 69844 Segmentation fault      (core dumped) "${MathematicaFE}" ${MESA_FLAG} -topDirectory "${TopDirectory}" "$@"

LinkConnect::linkc: -- Message text not found -- (LinkObject[8sni3_shm, 3, 1])
```
Note that line 154 of `/nix/store/.../.mathematica-wrapped` is the last non-empty line of that file.

### Additional context

I also get the error `sh: line 1: /bin/uname: No such file or directory` in the terminal as soon as I run `mathematica`.  However, this error might be a red herring.

The **GOOD NEWS** is that I found a hack to make Mathematica work: delete the file `~/.Mathematica/Autoload/PacletManager/Configuration/FrontEnd/init_13.2.0.0.m`.  Mathematica will re-write this file every time it opens, so my fix is to have a shell alias that deletes this file and runs `mathematica`.  Note that I still get the error `sh: line 1: /bin/uname: No such file or directory` every time I run `mathematica`, but everything (that I have tried thus far) still works otherwise.

I am attaching the offending `init_13.2.0.0.m` file [here](https://github.com/NixOS/nixpkgs/files/10428234/init_13.2.0.0.m.txt) in case it helps (it's a plain text file, so added a `.txt` extension as otherwise github would not let me attach it).

### Notify maintainers
@herberteuler

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-zen2, NixOS, 22.11 (Raccoon), 22.11.1580.e285dd0ca97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - channels(perlinm): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211117
