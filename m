From: "seapat" <seapat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] brave: stable, beta, and nightly + multi-architecture
Date: Sat, 11 Mar 2023 09:22:01 +0000
Message-ID: <197126.c1464869376@nixpkgs.nixlore.dev>
In-Reply-To: <197126@nixpkgs.nixlore.dev>
References: <197126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197126#issuecomment-1464869376
X-GitHub-Login: seapat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I thought I'd shared my code here for anyone looking to do the same (until this gets merged). You can use this overlay to make install the beta client as `brave-beta`. There is probably some more elegant way to fix the path assumptions but this worked for me.

```nix
{
  inputs,
  lib,
  ...
}: prev: final: {
  brave-beta = prev.brave.overrideAttrs (old: rec {
    pname = "brave-browser-beta";
    version = "1.50.86";
    src = final.fetchurl {
      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
      sha256 = "sha256-YNsjLWQC6IFvHnQ8uPyYTVFPbb677+RGZcJ0EjALw2E=";
    };

    installPhase =
      builtins.replaceStrings
      [
        "share/applications/brave-browser-stable.desktop" # path to desktop file
        "/usr/bin/brave-browser-stable" # content of dekstop file
        "brave.com/brave/brave-browser" # rename binary wrapper
        "/brave/" # rename various paths
        "/brave-browser." # rename various paths
        "bin/brave" # rename the binary
      ]
      [
        "share/applications/brave-browser-beta.desktop"
        "/usr/bin/brave-browser-beta"
        "brave.com/brave-beta/brave-browser-beta"
        "/brave-beta/"
        "/brave-browser-beta."
        "bin/brave-beta"
      ]
      prev.brave.installPhase;
    installCheckPhase =
      builtins.replaceStrings
      ["brave.com/brave"]
      ["brave.com/brave-beta"]
      prev.brave.installCheckPhase;
  });
}
```
