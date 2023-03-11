From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Sat, 11 Mar 2023 20:30:32 +0000
Message-ID: <212930.r1335926577@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#pullrequestreview-1335926577
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks super useful!
But I'm concerned about the failure modes for this download method. In contrast to an HTTP or S3 bucket download, a torrent download can get stuck with 0 peers. If this ends up being used in a package definition then that would stall the package build.
