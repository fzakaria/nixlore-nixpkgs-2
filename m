From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Wed, 14 Oct 2020 22:27:46 +0000
Message-ID: <98316.c708693659@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-708693659
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srid You could run `nixos-rebuild -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/gnome-3.38.tar.gz …`. No need to wait for rebase unless you depend on [something that is on latest nixos-unstable and not here](https://github.com/NixOS/nixpkgs/compare/gnome-3.38...nixos-unstable).

After we do rebase, the branch will not be usable for a while since this PR carries a glib update and the whole user-space will need rebuild. Even now, webkitgtk has not yet been built by Hydra so expect two to six hours of builds, depending on the beefiness of your machine.
