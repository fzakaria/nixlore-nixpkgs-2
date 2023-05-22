From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix lib32 dependencies
Date: Mon, 22 May 2023 08:39:43 +0000
Message-ID: <233360.c1556790009@nixpkgs.nixlore.dev>
In-Reply-To: <233360@nixpkgs.nixlore.dev>
References: <233360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233360#issuecomment-1556790009
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, I tried to get rid of the `steamPackages` reference there, but it turned out to be important, because `steamPackages` comes from the `with pkgs;`, not from the function arguments. I made it explicit that we're using `pkgs.steamPackages` now, so hopefully no one steps into the same trap as me next time.

(also, `with` statements considered harmful)
