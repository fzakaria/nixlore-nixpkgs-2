From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell broken when no nixpkgs flake or in NIX_PATH, and system's bash < 4.4
Date: Sun, 23 Jan 2022 14:46:22 +0000
Message-ID: <155706.c1019500108@nixpkgs.nixlore.dev>
In-Reply-To: <155706@nixpkgs.nixlore.dev>
References: <155706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155706#issuecomment-1019500108
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually now that I think about it, there are things later in stdenv that do require a modern version of bash.
Perhaps the best here would be to check on the version and exit early with a helpful message.
My only problem is that stdenv runs with both sh (in the bootstrapping stage) and bash (after bootstrapping). So the function would need to take the 2 things into account.
I'm going to think about this and try to find time next weekend.
