From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Wed, 19 Aug 2020 15:04:23 +0000
Message-ID: <95412.c676482659@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-676482659
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 
> We use `GTK_PATH` environment variable for both GTK 2 and GTK 3. @worldofpeace do you remember how does GTK choose matching version of modules?

Found this: 
~/nixpkgs/nixos/modules/programs/environment.nix:        GTK_PATH = [ "/lib/gtk-2.0" "/lib/gtk-3.0" ];

Could it be that a GTK app is just looking for libraries first in the gtk-2.0 regardless of the gtk-version being used in the application?
