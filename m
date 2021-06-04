From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hoogle service not building (regression in nixos 21.05)
Date: Fri, 04 Jun 2021 04:59:51 +0000
Message-ID: <125613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125613
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just attempted to switch channels from 20.09 to 21.05. NixOS build fails with the following message:
```
error: A definition for option `services.hoogle.packages.[function body].[definition 1-entry 6]' is not of type `package'. Definition values:
- In `/home/chris/nix/os/hoogle.nix': null
(use '--show-trace' to show detailed location information)
```
My `hoogle.nix` file looks like this:
```
{ pkgs, ... }:
{
  services.hoogle.enable = true;
  services.hoogle.port = 13723;
  services.hoogle.haskellPackages = (import <nixpkgs> { }).haskellPackages;
  services.hoogle.packages = p: [
    p.acme-functors
    p.aeson
    ... etc ...
```
I do not see anything in the release notes affecting hoogle, so this seems like a mistake. I suspect the culprit is 8ac4b251c8a319909a29aa103101eeed82ca7d3e.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125613
