From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: fails to build
Date: Tue, 22 Dec 2020 12:04:24 +0000
Message-ID: <107376.c749507538@nixpkgs.nixlore.dev>
In-Reply-To: <107376@nixpkgs.nixlore.dev>
References: <107376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107376#issuecomment-749507538
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this issue has been resolved since updating home-assistant to 2020.12.0 in b83e5b85bd373bafb292f56b3869799ebef90ba8. Unfortunately the updated version is not yet part of `nixos-unstable`.

Try the following to confirm:

```sh
$ nix-shell -p pkgs.home-assistant -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/b83e5b85bd373bafb292f56b3869799ebef90ba8.tar.gz --run "hass --version"
2020.12.0
```
