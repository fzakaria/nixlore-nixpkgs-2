From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Tue, 02 Feb 2021 22:50:48 +0000
Message-ID: <110813.c772068465@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-772068465
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk Thank you for all the assistance! I believe in the previous PR (that we reverted) we came to the same conclusion that the `ldgallery/viewer` package was already broken on Darwin.

I'll wait until tomorrow, so that people still have the opportunity to respond. Hopefully, nothing in the `master` branch will conflict in the meantime.

I also have to give `node2nix` some more thought on how to deal with these problematic packages, such as `zigbee2mqtt`. Sadly, the generation technique that I'm currently using has its limits, in particular on projects with 20K+ dependencies, and many levels of dependencies. This seems to become more common these days -- I think NPM can be considered a solution that automates code copy-and-pasting, that we used to do manually from Stackoverflow in the past.

Because NPM works so well, people are installing more and more package dependencies in projects (and those packages do the same) causing explosions of dependencies.

Probably in the near future, we may run into more weird limitations that the Nix package manager/Nix expression languages has difficulties coping with. That's why I think we have to be careful with adding new NPM projects to Nixpkgs, until I found a better to deal with these big/complex projects. This is still ongoing research.
