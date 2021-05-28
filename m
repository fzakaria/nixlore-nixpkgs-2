From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a package for SoftMaker Office 2018
Date: Fri, 28 May 2021 04:58:51 +0000
Message-ID: <124592.r670928676@nixpkgs.nixlore.dev>
In-Reply-To: <124592@nixpkgs.nixlore.dev>
References: <124592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124592#pullrequestreview-670928676
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your first PR!

I don't think we should package historical versions of SoftMaker Office. They are unmaintained and may contain known security vulnerabilities. Also, it increases the maintenance burden for the derivation, because if changes in packaging are needed, we need to treat historical versions differently.

People who really want to use historical versions can use an override, e.g.:

```nix
  environment = {
    systemPackages = with pkgs; [
      (softmaker-office.override {
        officeVersion = {
          edition = "2018";
          version = "982";
          hash = "sha256-A45q/irWxKTLszyd7Rv56WeqkwHtWg4zY9YVxqA/KmQ=";
        };
      })
    ];
  };

```
