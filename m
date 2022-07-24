From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File roller can't unzip rar files correctly
Date: Sun, 24 Jul 2022 12:04:07 +0000
Message-ID: <166241.c1193304195@nixpkgs.nixlore.dev>
In-Reply-To: <166241@nixpkgs.nixlore.dev>
References: <166241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166241#issuecomment-1193304195
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had issue with file roller unzip multipart rar today.

When I open the first part of multipart rar(3 files, 4gb each, extract total should be around 15gb) files from Nautilus, click extract and the result file only size around 5 gb. It seems file-roller stop at just finishing rar part1. And file roller still tells me extract successfully.

When I manually start file-roller from terminal with that file's first part, eg `$:file-roller xxx.part1.rar`, then click Extract, it actually works and extracts the file to its full size(15Gb) correctly.

Just bare minimum gnome with `programs.file-roller.enable = true; environment.systemPackages = pkgs.gnome.nautilus;` 

Not sure what goes wrong here.
