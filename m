From: "FlorianFreudiger" <FlorianFreudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains applications/products installed using JetBrains Toolbox won't start
Date: Wed, 22 Apr 2026 10:42:36 +0000
Message-ID: <240444.c4295521335@nixpkgs.nixlore.dev>
In-Reply-To: <240444@nixpkgs.nixlore.dev>
References: <240444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240444#issuecomment-4295521335
X-GitHub-Login: FlorianFreudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also just copy the entire [AppImage multiPkgs library list](https://github.com/NixOS/nixpkgs/blob/2bfec39a2d0cd8a535b4f4dfe0b5669f4517873a/pkgs/build-support/appimage/default.nix#L139-L253) and add extra libraries like this:
```nix
programs.nix-ld.libraries =
  (pkgs.appimageTools.defaultFhsEnvArgs.multiPkgs pkgs)
  ++ (with pkgs; [
    libsecret
  ]);
```
