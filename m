From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Wed, 11 May 2022 17:45:21 +0000
Message-ID: <95412.c1124078620@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-1124078620
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Bump? What exactly is needed to have this merged?
> 
> Initially there were issues with loading the right module for gtk2 and gtk3 apps but since gtk2 has been deprecated I should take a moment to remove that from the package and then it should be ready to merge.

Oh splendid! Just FYI, I tried adding this to my system, and there seems to at least be an issue with schemas and paths. Unless `appmenu-gtk3-module` is in `buildDeps`, a GTK program doesn't seem to be able to find gsettings schema and fails if `appmenu-gtk-module` is loaded.
In my case, I had it added to `environment.systemPackages` and separately to emacs' `buildDeps`.
