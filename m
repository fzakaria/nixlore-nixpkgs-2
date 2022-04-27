From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: prevent writing non-writable configuration
Date: Wed, 27 Apr 2022 09:35:45 +0000
Message-ID: <146241.c1110785915@nixpkgs.nixlore.dev>
In-Reply-To: <146241@nixpkgs.nixlore.dev>
References: <146241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146241#issuecomment-1110785915
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Putting the config file into the nix store should maybe print a warning, because it can contain secrets, which would be world readable in the store. OTOH wpa_supplicant does support secrets, e.g. certificates, in external files, so there are configurations where putting the config in the store is very reasonable.

Yes, it would be nice to somehow be able to prevent accidentally having secrets in the store like that - but indeed there are also situations where it is fine. Perhaps the startup script should check the file has tight permissions, with an "I know what I am doing" option to disable that check? Anyway, I think it is reasonable to have that as a follow-up task, and it doesn't need to block this PR.
