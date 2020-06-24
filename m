From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaxg: Removed unstable from name
Date: Wed, 24 Jun 2020 17:30:39 +0000
Message-ID: <91406.c648959646@nixpkgs.nixlore.dev>
In-Reply-To: <91406@nixpkgs.nixlore.dev>
References: <91406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91406#issuecomment-648959646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env` without `-A` is not really recommended since it needs to scan the whole nixpkgs for package with matching name. We really need to remove it from docs. I would suggest adding `alias npkge=nix-env -f '<nixpkgs>'` or `alias npkge=nix-env -f channel:nixpkgs-unstable` and then using `npkge -iA yaxg` if you find the fully qualified command too long.

Yeah, where to put `unstable` in the name is point of contention since the name splitting is not a very good design, see the discussion in https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-630326316.
