From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Houdini 19.5.569` license server not installed
Date: Thu, 22 May 2025 13:17:35 +0000
Message-ID: <251551.c2901198837@nixpkgs.nixlore.dev>
In-Reply-To: <251551@nixpkgs.nixlore.dev>
References: <251551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251551#issuecomment-2901198837
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working now with nixpkgs houdini (20.5.370).

This is for home manager. 

```nix
home.packages = with pkgs; [
        (let
          inherit (config.home) username;
          inherit (lib) getExe;
          houdiniExe = getExe houdini;
          sesinetdExe = "${houdini}/houdini/sbin/sesinetd";
          licenseDir = "${config.xdg.dataHome}/houdini/licenses";
        in
          writeShellApplication {
            name = "houdini_start";
            runtimeInputs = [];
            text = ''
              mkdir -p ${licenseDir}
              ${sesinetdExe} ${licenseDir} --user ${username} --group ${username}
              ${houdiniExe}
            '';
          })
];
```

Would it make sense to package a wrapper with houdini like this? We could probably fill in the `--user` and `--group` dynamically (through env or if there's some better way).
