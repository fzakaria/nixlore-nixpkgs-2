From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overleaf: init at 4.2 & nixos/overleaf: init
Date: Thu, 27 Apr 2023 09:02:14 +0000
Message-ID: <216889.r1403553998@nixpkgs.nixlore.dev>
In-Reply-To: <216889@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889#pullrequestreview-1403553998
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package and module are nearly ready, but maybe it should be made more explicit that the Community Edition does not easily allow restricting access to their project compilation folder on the disk, meaning each Overleaf user has basically the same system permissions as the systemd unit user.

One way to prevent this is to use Dockerized images of TeXLive, which I have tested but we cannot require NixOS users to enable Docker, and it also slows the compilation process.

Maybe there are ways to use systemd for this, but it seems to require patching the source code quite a lot.
