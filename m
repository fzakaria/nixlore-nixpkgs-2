From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Wed, 17 Feb 2021 03:56:18 +0000
Message-ID: <113303.c780279696@nixpkgs.nixlore.dev>
In-Reply-To: <113303@nixpkgs.nixlore.dev>
References: <113303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303#issuecomment-780279696
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think creating a module for this package and making mailutils depend on the module instead of the package itself would be an improvement. From what I understand, this package consists of two parts: a command line utility for quick diagnosis and a daemon for system monitoring. The email notification feature is only required for a subset of users who runs the daemon.

This change would benefit users of all platforms. For macOS users, it would remove the need the need to allow insecure packages and reduce installation time by nearly 11 minutes (10 minutes and 40 seconds of which is consumed by building mailutils and its dependencies). NixOS users would benefit by having a proper module for the daemon. Finally, for all users, this would result in a 20x reduction in package closure size.
