From: "hurricanehrndz" <hurricanehrndz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.1.0 -> 7.1.3
Date: Mon, 19 Apr 2021 22:54:24 +0000
Message-ID: <116068.c822841223@nixpkgs.nixlore.dev>
In-Reply-To: <116068@nixpkgs.nixlore.dev>
References: <116068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116068#issuecomment-822841223
X-GitHub-Login: hurricanehrndz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second issue maybe related to this:
https://github.com/PowerShell/PowerShell/issues/6675

This is my working overlay
```nix
inputs@{ ... }:
final: prev:

{
  powershell = prev.powershell.overrideAttrs (old: {
    installPhase = ''
      chmod +x pwsh
    '' + old.installPhase;
    installCheckPhase = "";
  });
}
```
