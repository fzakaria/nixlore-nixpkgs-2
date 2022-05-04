From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fusion 360 through wine
Date: Wed, 04 May 2022 19:24:44 +0000
Message-ID: <171182.c1117735913@nixpkgs.nixlore.dev>
In-Reply-To: <171182@nixpkgs.nixlore.dev>
References: <171182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171182#issuecomment-1117735913
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just letting you know that in the past proposals to add Windows applications to Nixpkgs have been rejected.

Of course, that doesn't mean you can't package Fusion 360. A number of approches have been developed and are discussed [here](https://discourse.nixos.org/t/what-is-your-approach-to-packaging-wine-applications-with-nix-derivations/12799).

Based on the link you provided, the most similar Nix-based approach is [wrapWine](https://github.com/lucasew/nixcfg/blob/master/packages/wrapWine.nix).

One tricky aspect will be dealing with the URL to download the application. If you can't provide a url that you can use with `fetchurl`, then you can use `requireFile`, which makes it possible to manually download the installer and then shove it into the Nix store so that your package can find it. Here's an example of how to use it: https://github.com/emmanuelrosa/erosanix/blob/master/pkgs/amazon-kindle/default.nix#L22
