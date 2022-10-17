From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: init at 0.2.0
Date: Mon, 17 Oct 2022 08:22:41 +0000
Message-ID: <195221.c1280472719@nixpkgs.nixlore.dev>
In-Reply-To: <195221@nixpkgs.nixlore.dev>
References: <195221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195221#issuecomment-1280472719
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good (though a local build on 16-core i9 took 65 minutes for some reason :sweat_smile:). One possible improvement I see is that the derivation includes all 16×4 variants of the theme, each of which has a size of ~7M (16×4×4 variants if you count cursor size). The total size of the package is 500M, which you then need to install even if most people will effectively only use one of the variants. Maybe it would make sense to expose the variants individually instead of as one big derivation.
