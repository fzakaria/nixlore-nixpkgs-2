From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Fri, 23 Sep 2022 07:38:26 +0000
Message-ID: <161278.c1255888756@nixpkgs.nixlore.dev>
In-Reply-To: <161278@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#issuecomment-1255888756
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gdamjan Portable Services seem to support not only images, but directories as well. Have you considered adding support for the latter? It might be overkill for this PR and could be a follow up, just not sure about the functions interface yet.

Supporting directories might make it easier to build portable services which just mount the hosts nix store. This would make them less portable, as that obviously would require NixOS on the host, but could be useful to benefit from the sandboxing.

EDIT: might not be as useful as I thought, because we are currently building systemd without portabled by default. So that would require users to rebuild their hosts systemd
