From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hebrew spell checker by default
Date: Mon, 03 Jan 2022 22:38:22 +0000
Message-ID: <152981.c1004405358@nixpkgs.nixlore.dev>
In-Reply-To: <152981@nixpkgs.nixlore.dev>
References: <152981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152981#issuecomment-1004405358
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume language specific libraries like voikko or hspell provide features that are more adapted to their respective languages, whereas aspell dictionaries are just glorified word lists. But not being speaker of those languages I am not able to tell.

There is really no simple way to implement dynamically loaded modules with Nix packages. One common method is installing the modules to a global path like `/run/current-system/sw/lib/program-xyz/plug-ins` and patching the plug-in loader to look there but that will only work on NixOS (or require manual installation to the directory on other platforms) and smells of FHS. Slightly nicer option is patching the plug-in loader to use plug-in path from some environment variable and then list store paths of individual modules in it but that still requires the env var to be defined somewhere (either in NixOS module or program wrapper).

And that assumes the dependency can be loaded dynamically (not sure if that is the case here).
