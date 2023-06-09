From: "QuantumCoded" <QuantumCoded@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GDLauncher
Date: Fri, 09 Jun 2023 10:11:28 +0000
Message-ID: <151244.c1584328400@nixpkgs.nixlore.dev>
In-Reply-To: <151244@nixpkgs.nixlore.dev>
References: <151244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151244#issuecomment-1584328400
X-GitHub-Login: QuantumCoded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you really need to get this to work you can wrap the appimage using `appimageTools`.

```nix
{ appimageTools, fetchurl }:

appimageTools.wrapType1 {
  name = "gdlauncher";
  src = fetchurl {
    url = "https://github.com/gorilla-devs/GDLauncher/releases/download/v1.1.30/GDLauncher-linux-setup.AppImage";
    hash = "sha256-4cXT3exhoMAK6gW3Cpx1L7cm9Xm0FK912gGcRyLYPwM=";
  };
}
```
