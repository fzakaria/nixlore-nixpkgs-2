From: "jorisvandijk" <jorisvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use the GitHub Copilot plugin in Rider
Date: Mon, 27 Mar 2023 15:15:41 +0000
Message-ID: <223399.c1485313925@nixpkgs.nixlore.dev>
In-Reply-To: <223399@nixpkgs.nixlore.dev>
References: <223399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223399#issuecomment-1485313925
X-GitHub-Login: jorisvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I worked around this by doing jank stuff. https://gitea.krutonium.ca/Krutonium/NixOS/src/branch/master/user/krutonium-hm-extras/packages.nix#L11-L22

Thank you for the suggestion. I gave it a try, but am not familiar with "jank stuff". I did the following, which did not work:
```
home.packages = with pkgs; 
    let
      riderScript = pkgs.writeShellScriptBin "rider"
        ''
          ${pkgs.steam-run}/bin/steam-run ${pkgs.jetbrains.rider}/bin/rider
        '';
      rider = pkgs.jetbrains.rider.overrideAttrs (oldAttrs: { meta.priority = 10; });
    in
  [
    steam-run
    jetbrains.rider
    ...
  ];
```

Any suggestions @Krutonium? 

I should add I also tried without the pkgs. in front of each package as I run home.packages = with pkgs;

**EDIT:**
Interestingly, running rider with `steam-run rider` from terminal did allow me to log in. Unfortunately re-running it without steam-run breaks it again. For now I can manually run it with steam-run, but that's not really a solution to this bug.
