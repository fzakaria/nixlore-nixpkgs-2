From: "jeremycadams" <jeremycadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Sun, 05 Oct 2025 21:07:49 +0000
Message-ID: <180175.c3369330848@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-3369330848
X-GitHub-Login: jeremycadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added 

`systemd.services.tailscaled.after` = ["systemd-networkd-wait-online.service"];`

to my config with a 24.11 original install. Still get the problem. Took Tailscale down with `sudo tailscale down` directly from my box (since I use Tailscale's SSH from my desktop computer upstairs) and then attempted to `sudo nixos-rebuild test`. Same problem.

I finally determined that my error was an erroneous line where I had forgotten to write the whole syntax:

`{
  hardware.ckb-next.enable
}`

which should have been:
`{
  hardware.ckb-next.enable = true;
}`

I've confirmed that the NetworkManager-wait-online error can rear its ugly head on my other server if I screw up a line of a Postgresql database authentication definition. 

So check your configuration.nix files very thoroughly. If you're running into this problem you may have made a syntax or logic error elsewhere in your config than directly where the error message is telling you the problem exists.
