From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/spacenavd: run as user service
Date: Thu, 08 Apr 2021 19:15:12 +0000
Message-ID: <118617.c816082800@nixpkgs.nixlore.dev>
In-Reply-To: <118617@nixpkgs.nixlore.dev>
References: <118617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118617#issuecomment-816082800
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The binary is installed setuid root in order to be able to modify /etc/spnavrc and send signals to the daemon. However, it was designed from start to be as secure as possible.

Huuh, yeah, this won't work editing files in the nix store, and running as setuid root isn't even required on user services.
