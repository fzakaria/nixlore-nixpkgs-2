From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/update.nix does not work with some packages
Date: Tue, 09 Feb 2021 21:05:59 +0000
Message-ID: <112583.c776243922@nixpkgs.nixlore.dev>
In-Reply-To: <112583@nixpkgs.nixlore.dev>
References: <112583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112583#issuecomment-776243922
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this might be because packages are deduplicated based on the value of `updateScript`. If multiple packages use the same value, as will be more and more common now that we pass the updated attribute using an environment variable.

Perhaps we should change the nubbing to `package.meta.position`:

https://github.com/NixOS/nixpkgs/blob/a6fa79639a8334087c06e2ca9446ba0a9ce730af/maintainers/scripts/update.nix#L50
