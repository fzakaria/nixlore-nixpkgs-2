From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot rebuild NixOS with system76 kernel modules
Date: Tue, 31 May 2022 20:58:11 +0000
Message-ID: <175592.c1142633667@nixpkgs.nixlore.dev>
In-Reply-To: <175592@nixpkgs.nixlore.dev>
References: <175592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175592#issuecomment-1142633667
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened PR. https://github.com/NixOS/nixpkgs/pull/175640

Till the package makes it to the cache you can try overriding it, just be careful. This is what I have been using, but it's not working yet.

```
{ pkgs, config, lib, ... }:
{
  nixpkgs = {
    overlays = [
      (self: super: {
        system76-firmware = super.system76-firmware.overrideAttrs (old: {
          src = super.fetchFromGitHub {
            owner = "pop-os";
            repo = "system76-firmware";
            rev = "1.0.39";
            sha256 = "sha256-nPHBL73hmvW9z5SQjmfu+ozMXxUEajNQxNtE/V9QwZ0=";
          };
          cargoSha256="sha256-BrzicLj7FbUqRG1BgQIRqh801tRQpRZkHSiX3ekAYqc=";
      });
      })
  ];
};
}
```
