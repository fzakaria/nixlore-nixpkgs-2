From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nofail mount option not having intended effect with ZFS
Date: Thu, 17 Jun 2021 13:07:48 +0000
Message-ID: <116678.c863223824@nixpkgs.nixlore.dev>
In-Reply-To: <116678@nixpkgs.nixlore.dev>
References: <116678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116678#issuecomment-863223824
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out my case was because of some bind mounts that depended on the mounts I had set to `nofail`. Failing dependencies-of-dependencies were still included into `local-fs.target`s `Required` dependencies. When I set everything to `nofail` it started working.
