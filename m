From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate transitive closure of dependencies in `texlive.combine`
Date: Fri, 20 Nov 2020 17:56:09 +0000
Message-ID: <104392.c731320429@nixpkgs.nixlore.dev>
In-Reply-To: <104392@nixpkgs.nixlore.dev>
References: <104392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104392#issuecomment-731320429
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It seems though that `tlmgr` is perfectly capable of creating a transitive dependency closure (see https://github.com/TeX-Live/texlive-source/blob/trunk/texk/texlive/linked_scripts/texlive/tlmgr.pl#L3669)

tlmgr relies on TL PDB, apparently?

And why pkgs.nix would need to care about transitive closure, Nix can give you the closure of a package

>From what I found in a case study of the package `subfiles` which has as dependency the packages `import` and `verbatim`, there is no clear file where packages declare their dependencies, so I guess `tlmgr` does its job in an ad-hoc manner (e.g. it seems that `RequirePackage` calls seem a good heuristic for dependencies, though knowing tex, there are probably many others)

So you want to say that upstream TL PDB does not list the «import» dependency? Is it not an upstream issue then?
