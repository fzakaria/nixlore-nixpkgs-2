From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers=false and root.hashedPassword is set, yet nixos-install prompts for password:
Date: Fri, 20 Nov 2020 01:30:03 +0000
Message-ID: <95778.c730785351@nixpkgs.nixlore.dev>
In-Reply-To: <95778@nixpkgs.nixlore.dev>
References: <95778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95778#issuecomment-730785351
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a failing activation script and am seeing the same problem.

I saw this: 

```
# Ask the user to set a root password, but only if the passwd command
# exists (i.e. when mutable user accounts are enabled).
if [[ -z $noRootPasswd ]] && [ -t 0 ]; then
    if nixos-enter --root "$mountPoint" -c 'test -e /nix/var/nix/profiles/system/sw/bin/passwd'; then
        set +e
        nixos-enter --root "$mountPoint" -c 'echo "setting root password..." && /nix/var/nix/profiles/system/sw/bin/passwd'
```

in https://github.com/NixOS/nixpkgs/blob/c7b9a25365b3d90f1d34ddab43e4e218c61e388e/nixos/modules/installer/tools/nixos-install.sh#L200-L205 and wondered if there was a regression in that test. However, I checked channel versions all the back to 09e59ad5791d965d9bfbc51fdc27a687cae2e6b9 -- 17.09 -- and:

```
[...]
/nix/store/zqrpfxj7vmf5qx8l15q1dm67rir7h8zg-nixos-system-nixos-17.09.git.09e59ad

[grahamc@Petunia:~/projects/github.com/NixOS/nixpkgs]$ test -L result/sw/bin/passwd; echo $?
0
```

Now I'm wondering if this is still a bug in the script, or a bug with the activation scripts ...
