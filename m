From: "1553007" <1553007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use hashedPassword with mkpasswd package
Date: Thu, 02 Feb 2023 03:35:35 +0000
Message-ID: <214101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214101
X-GitHub-Login: 1553007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
For the purpose of changing `root`'s password, I did these following steps and reboot my server but then I cannot login with the new password. I tried with the old one but it doesn't let me in. Is there any default password if the configuration is incorrect? 
I currently cannot access any files on my server. Please help me with this issue. Thanks.


### Steps to reproduce
Old `configuration.nix`. I can login my server with root's password is `123`.
```
...
users.extraUsers.root.initialHashedPassword =
        "$6$EBvtsLbj72mgQsV$4dFx76vOnDdWRxME2vp7l0zNQj9bknZjxUL5V1v0B9LNDyrbWxOB7SvlgwajpSpLRZQ6QikXb6dmp5x4aKJhH."; # 123
...
```
New `configuration.nix`. I pass `customRootPassword = SecretPassword!` but then I cannot use it to login my server.
```
...
hashedPasswordFile = pkgs.runCommand "gen-custom-root-password" { buildInputs = [ pkgs.mkpasswd ]; } ''${
    if customRootPassword != null && builtins.stringLength customRootPassword >= 5 then ''mkpasswd -m sha-512 ${customRootPassword} > $out''
    else ''echo '$6$EBvtsLbj72mgQsV$4dFx76vOnDdWRxME2vp7l0zNQj9bknZjxUL5V1v0B9LNDyrbWxOB7SvlgwajpSpLRZQ6QikXb6dmp5x4aKJhH.' > $out''
  }'';
users = {
        mutableUsers = true;
        extraUsers.root = {
          initialHashedPassword = builtins.readFile hashedPasswordFile;
          hashedPassword = builtins.readFile hashedPasswordFile;
        };
      };
...
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixpkgs-18.03.133402.cb0e20d6db9"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```
The result above is generated from a docker container I used to build my Nixos package image. I also attached `/etc/passwd` file as below.

```
sh-4.4# pwd
/etc
sh-4.4# ls
group  hostname  hosts	mtab  nix  nsswitch.conf  passwd  resolv.conf
sh-4.4# cat /etc/passwd
root:x:0:0::/root:/run/current-system/sw/bin/bash
nixbld1:x:30001:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld2:x:30002:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld3:x:30003:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld4:x:30004:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld5:x:30005:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld6:x:30006:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld7:x:30007:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld8:x:30008:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld9:x:30009:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld10:x:30010:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld11:x:30011:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld12:x:30012:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld13:x:30013:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld14:x:30014:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld15:x:30015:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld16:x:30016:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld17:x:30017:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld18:x:30018:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld19:x:30019:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld20:x:30020:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld21:x:30021:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld22:x:30022:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld23:x:30023:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld24:x:30024:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld25:x:30025:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld26:x:30026:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld27:x:30027:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld28:x:30028:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld29:x:30029:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld30:x:30030:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld31:x:30031:30000::/var/empty:/run/current-system/sw/bin/nologin
nixbld32:x:30032:30000::/var/empty:/run/current-system/sw/bin/nologin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214101
