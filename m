From: "zaporter" <zaporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pithos: add gdk-pixbuf2.0 dependency, update maintainers
Date: Sun, 26 Feb 2023 02:55:54 +0000
Message-ID: <217273.c1445255477@nixpkgs.nixlore.dev>
In-Reply-To: <217273@nixpkgs.nixlore.dev>
References: <217273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217273#issuecomment-1445255477
X-GitHub-Login: zaporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, sorry! For some reason I missed that part of the documentation. Will do.

Also, I am using the ruby version because the normal one doesn't work. I have spent a fair bit of time digging into this and I've realized that pithos doesn't need rubyPackages.gdk_pixbuf, but its dependency, rubyPackages.gio2.

This led me to look into using the nixpkgs.glib package because that builds gio, however that doesn't work. At this point, I suspect it is because the ruby gio2 package exports the linkable libraries whereas the nixpkgs.glib package doesn't seem to export gio2.so. I will be looking into this more. Right now I am considering three options:
1) Update the nixpkgs.glib package to include an option to export the gio (and possibly other .so files) so that nixpkgs.pithos can just rely on that.
2) Create nixpkgs.gio after I rip apart the ruby module and convert it to a nix package
3) Just keep the ruby import 

Unless anyone else has any advice, I will probably look into moving forward with option 2. 


Thank everyone for you help! I really appreciate it.
