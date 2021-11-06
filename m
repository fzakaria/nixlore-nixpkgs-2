From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.3.0 -> 1.4.0
Date: Sat, 06 Nov 2021 12:48:01 +0000
Message-ID: <143345.r799442474@nixpkgs.nixlore.dev>
In-Reply-To: <143345@nixpkgs.nixlore.dev>
References: <143345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143345#pullrequestreview-799442474
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The test doesn't evaluate anymore. First of all, you have to use `runCommand` rather than `runCommandNoCC` (fixed in a `yarn2nix` on nixpkgs master IIRC) and when you do this, it still fails like this:

```
error: undefined variable 'plausibleConsole'

       at /home/ma27/Projects/nixpkgs/nixos/modules/services/web-apps/plausible.nix:166:36:

          165|
          166|     environment.systemPackages = [ plausibleConsole ];
             |                                    ^
          167|
(use '--show-trace' to show detailed location information)

```
