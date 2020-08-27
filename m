From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Thu, 27 Aug 2020 00:26:17 +0000
Message-ID: <95412.c681191458@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-681191458
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual error
> /libappmenu-gtk-module.so cannot be loaded.
GTK+ 2.x symbols detected. Using GTK+ 2.x and GTK+ 3 in the same process is not supported.
Gtk-Message: 20:34:49.300: Failed to load module "appmenu-gtk-module"

I used to get in pantheon, but I PR'd a change for them to use `GTK3_MODULES` because they only had a gtk3 module. And then that message went away. 

> Could it be that a GTK app is just looking for libraries first in the gtk-2.0 regardless of the gtk-version being used in the application?

That's possible, since I don't think on distros outside nixos people really set `GTK_PATH` like this. Would have to check the code to see how it recurses for them.
