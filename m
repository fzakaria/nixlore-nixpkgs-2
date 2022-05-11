From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Wed, 11 May 2022 18:31:42 +0000
Message-ID: <95412.c1124158718@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-1124158718
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding this module as dependency to every package would be overkill
> 
> I think correct solution here should be
> 
> ```nix
> {
>   environment.pathsToLink = ["/share/gsettings-schemas"];
> }
> ```
> 
> Or writing module, which will add it to XDG_DATA_DIRS directly

The module's schema is actually linked into `/run/current-system/sw/share`, which is in $XDG_DATA_DIRS. I have no clue why glib/gtk can't pick it up and I haven't debugged any further.
