From: "izzqz" <izzqz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: won't start first time
Date: Fri, 19 Jan 2024 10:37:23 +0000
Message-ID: <246509.c1900159622@nixpkgs.nixlore.dev>
In-Reply-To: <246509@nixpkgs.nixlore.dev>
References: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509#issuecomment-1900159622
X-GitHub-Login: izzqz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is gone when I just install vscode insiders.

Home manager config:
```nix
programs.vscode.enable = true;
programs.vscode.package = (pkgs.vscode.override{ isInsiders = true; }).overrideAttrs (oldAttrs: rec {
  src = (builtins.fetchTarball {
    url = "https://update.code.visualstudio.com/latest/linux-x64/insider";
    sha256 = "1cvyaxf1grmilvi0rnfi2qs8qmk9z2b1im6pp2c64barb4733vh5";
  });
  version = "latest";
});
```

But looks like it's better to use flake input for it instead.
