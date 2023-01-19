From: "benotn" <benotn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.pygls: 0.13.0 -> 1.0.0
Date: Thu, 19 Jan 2023 11:57:31 +0000
Message-ID: <204457.c1396860643@nixpkgs.nixlore.dev>
In-Reply-To: <204457@nixpkgs.nixlore.dev>
References: <204457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204457#issuecomment-1396860643
X-GitHub-Login: benotn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmake-language-server-0.1.6 still uses pygls-0.13.0 (they have updated it on master https://github.com/regen100/cmake-language-server/commit/a28d3803ad6b1b78978d39a842a1e66b7c2c6720) which means if you update pygls to 1.0.0 it breaks.

Otherwise if you don't update pygls to 1.0.0 jedi-language-server (and with it vs-code.extensions.ms-python.python) remains broken. I see three options:
1. Downgrade jedi-language-server to 0.39.0. 
2. Wait until cmake-language-server cuts a new release and then merge this PR.
3. Add a custom pygls-0.13.0 to cmake-language-server in nixpkgs inside this PR. Once they cut a new release you could remove this hack.

Option 1 and 2 are not exclusive. Regarding option 3) I don't know if it is considered good style in nixpkgs to add a custom python dependency.
