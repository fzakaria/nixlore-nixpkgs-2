From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SmartGit is not starting, crashes with error "Could not create transient scope for PID"
Date: Tue, 13 Sep 2022 19:53:11 +0000
Message-ID: <185830.c1245887469@nixpkgs.nixlore.dev>
In-Reply-To: <185830@nixpkgs.nixlore.dev>
References: <185830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185830#issuecomment-1245887469
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the problem is with `smartgithg`'s usage of  `wrapGAppsHook`, i.e. between https://github.com/NixOS/nixpkgs/blob/b70a718f7f04358f6ca5454d75f3e9d5153ae6f3/pkgs/applications/version-management/smartgithg/default.nix#L22 and https://github.com/NixOS/nixpkgs/blob/b70a718f7f04358f6ca5454d75f3e9d5153ae6f3/pkgs/applications/version-management/smartgithg/default.nix#L38

---

I'm not familiar with how `wrapGappsHook` works and don't have enough `nix` knowledge to understand it and produce a fix quickly, but with the following workaround/hack everything works for me, including the `.desktop` file. 
```nix
      # workaround for https://github.com/NixOS/nixpkgs/issues/185830 todo remove this when the issue is fixed
      (
        let
          sg = pkgs.smartgithg;
        in
          pkgs.runCommand "${sg.name}-hab25-workaround" {} ''
            mkdir $out
            ln --symbolic ${sg}/* $out
            rm $out/bin
            mkdir $out/bin
            newExe="$out/bin/smartgit"
            echo "\
              #!${pkgs.lib.getExe pkgs.bash}
              export PATH=${pkgs.jre}/bin:\$PATH
              exec sh ${sg}/bin/.smartgit-wrapped \
              " > $newExe
            chmod +x $newExe
          ''
      )
```
If you wish to use this, make sure to make the above package, but not `pkgs.smartgithg`,  available in your environment's `$PATH`, so that you don't face ambiguity problems.
