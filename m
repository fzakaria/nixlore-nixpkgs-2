From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlay for redistributable + relocatable packages
Date: Mon, 06 Feb 2023 01:05:53 +0000
Message-ID: <214832.c1418342108@nixpkgs.nixlore.dev>
In-Reply-To: <214832@nixpkgs.nixlore.dev>
References: <214832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214832#issuecomment-1418342108
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least no absolute paths to `/nix/store`. For darwin outputs it might have absolute paths to system libraries and files, for linux outputs it might have absolute paths to `/usr/bin/env` and `/lib64/ld-linux-x86-64.so.2` since they exist both on nix and non-nix linux systems (though in my testing both the dynamic link interpreter reference in the elf headers and shebangs can be relative, so that might not be necessary).

Yes, it would solve the use cases described in those two issues, but this isn't about changing how nix works, it's about adding a separate type of nixpkgs outputs, and wouldn't require any implementation or design changes to nix itself. It's not about changing nix and nixpkgs so they themselves can be used without requiring `/nix/store` or a system wide installation of nix, it's about changing only nixpkgs so that packages can target systems without nix.
