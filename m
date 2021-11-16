From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: prevent writing non-writable configuration
Date: Tue, 16 Nov 2021 15:58:56 +0000
Message-ID: <146241.r807507702@nixpkgs.nixlore.dev>
In-Reply-To: <146241@nixpkgs.nixlore.dev>
References: <146241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146241#pullrequestreview-807507702
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We also ran into this and simply did `preStart = lib.mkForce "";`.

Putting the config file into the nix store should maybe print a warning, because it can contain secrets, which would be world readable in the store. OTOH wpa_supplicant does support secrets, e.g. certificates, in external files, so there are configurations where putting the config in the store is very reasonable.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
