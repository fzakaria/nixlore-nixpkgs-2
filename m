From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatic screen resize no longer works after upgrading to nixos 22.05
Date: Sun, 19 Jun 2022 00:05:09 +0000
Message-ID: <176644.c1159585424@nixpkgs.nixlore.dev>
In-Reply-To: <176644@nixpkgs.nixlore.dev>
References: <176644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176644#issuecomment-1159585424
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the the following to my configuration.nix file fixed the issue. 

~~~~
services.xserver.videoDrivers = [ "vmware" ];  
~~~~

Found this via the comment above. A similar issue addressed [here](https://discourse.nixos.org/t/nixos-inside-vmware-dual-monitor-stopped-working/19646) has the same suggestion.

The root cause appears to be this [commit](https://github.com/NixOS/nixpkgs/commit/5157246aa4fdcbef7796ef9914c3a7e630c838ef)?
