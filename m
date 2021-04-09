From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tailscale: add openresolv to path
Date: Fri, 09 Apr 2021 18:36:03 +0000
Message-ID: <118742.c816880835@nixpkgs.nixlore.dev>
In-Reply-To: <118742@nixpkgs.nixlore.dev>
References: <118742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118742#issuecomment-816880835
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale supports programming NetworkManager already (as well as openresolve and systemd-resolved), although right now there's a bug that makes us incorrectly miss NetworkManager if openresolv is managing /etc/resolv.conf (even if NM itself is also using openresolv to push configs).

More generally, this is a problem with NixOS: there's not good way to figure out "how did the user _want_ DNS to be managed?" Depending on your configuration.nix, the correct answer might be resolved, networkmanager, openresolv, or "none of the above".

For Tailscale 1.8 I'm revamping our detection heuristic, which may give better results, but it's a bit of a uniquely nixos problem :/
