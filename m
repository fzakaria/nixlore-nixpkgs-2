From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers=false and root.hashedPassword is set, yet nixos-install prompts for password:
Date: Fri, 20 Nov 2020 02:24:07 +0000
Message-ID: <95778.c730804032@nixpkgs.nixlore.dev>
In-Reply-To: <95778@nixpkgs.nixlore.dev>
References: <95778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95778#issuecomment-730804032
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
02:22 <clever> nixos/modules/config/users-groups.nix:      filter types.shellPackage.check shells;
02:22 <clever> gchristensen: this looks fishy
02:22 <clever> 156         type = types.either types.shellPackage types.path;
02:22 <clever> 157         default = pkgs.shadow;
02:22 <clever> 422   systemShells =
02:22 <clever> 426       filter types.shellPackage.check shells;
02:22 <gchristensen>     environment.systemPackages = systemShells;
02:23 <clever> gchristensen: yeah, the default .shell for users is shadow (aka nologin)
02:23 <clever> despite the users.defaultShell being bash
02:23 <gchristensen> yeah so
02:23 <clever> and then it will filter the .shell of each user, on it being a valid shell
02:23 <clever> and install them in systemPackages for you
02:23 <gchristensen> it used to not add shadow to systemPackages b/c it wasn't a "shell"
02:23 <clever> when shadow got fixed, it started passing that test
```
