From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.50.2
Date: Tue, 13 Apr 2021 03:35:19 +0000
Message-ID: <119281.r634141967@nixpkgs.nixlore.dev>
In-Reply-To: <119281@nixpkgs.nixlore.dev>
References: <119281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119281#pullrequestreview-634141967
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it's building locally with nixpkgs-review, ofborg bot is failing due to some issue with the xdg_utils dependency (which by the way is also not in your buildInputs or nativeBuildInputs).

I also have issues running the application once built. I'm guessing it has something to do with the way the extracted appimage is being wrapped. You might want to look into how other appimage-extracted packages use appimageTools.wrapType2. An example being [nuclear](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/nuclear/default.nix)
