From: "jmgrosen" <jmgrosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: fails to build
Date: Tue, 22 Dec 2020 23:12:23 +0000
Message-ID: <107376.c749828009@nixpkgs.nixlore.dev>
In-Reply-To: <107376@nixpkgs.nixlore.dev>
References: <107376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107376#issuecomment-749828009
X-GitHub-Login: jmgrosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think #106659 fixed this, but `nixos-unstable` is having build problems.

That said, if you want a hack around this issue, this works for me:
```nix
services.home-assistant.package = (pkgs.home-assistant.override {
  packageOverrides = self: super: {
    hass-nabucasa = super.hass-nabucasa.overridePythonAttrs (old: {
      postPatch = old.postPatch + "\n" + ''sed -i 's/"attrs.*"/"attrs"/' setup.py'';
    });
  };
}).overridePythonAttrs (old: {
  postPatch = let oldPatch = lib.splitString "\n" old.postPatch;
                  toAdd = [
                    ''  --replace "attrs==19.3.0" "attrs>=19.3.0" \''
                    ''  --replace "pip>=8.0.3,<20.3" "pip" \''
                  ];
              in lib.concatStringsSep "\n" (lib.take 1 oldPatch ++ toAdd ++ lib.drop 1 oldPatch);
  disabledTests = old.disabledTests ++ [ "test_media_view" ];
});
```
