From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Thu, 20 Oct 2022 07:53:52 +0000
Message-ID: <173661.c1285097638@nixpkgs.nixlore.dev>
In-Reply-To: <173661@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#issuecomment-1285097638
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin strange, I have such a result, and the sizes are same:

Result with PR:
```
du -shc --apparent-size $(readlink -f result/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso) 
1,9G    /nix/store/1pj7g3cldsxbkgi1y50vkbvjj4hnllc1-nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso
1,9G    total
```

Result without PR (`git checkout HEAD~7`):
```
du -shc --apparent-size $(readlink -f result/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso)
1,9G    /nix/store/sx3lc13lsl5z7ly4z4x9cl79samphbmy-nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso
1,9G    total
```

From somewhere, are added nixpkgs sources with git history to image:
```
du -d 1 -hc  /nix/.ro-store/5q1kw0svyl0j3p1jwc0yv20x1sa63bw5-source/
1.2G    /nix/.ro-store/5q1kw0svyl0j3p1jwc0yv20x1sa63bw5-source/.git
53K     /nix/.ro-store/5q1kw0svyl0j3p1jwc0yv20x1sa63bw5-source/.github
788K    /nix/.ro-store/5q1kw0svyl0j3p1jwc0yv20x1sa63bw5-source/doc
479K    /nix/.ro-store/5q1kw0svyl0j3p1jwc0yv20x1sa63bw5-source/lib
563K    /nix/.ro-store/5q1kw0svyl0j3p1jwc0yv20x1sa63bw5-source/maintainers
13M     /nix/.ro-store/5q1kw0svyl0j3p1jwc0yv20x1sa63bw5-source/nixos
109M    /nix/.ro-store/5q1kw0svyl0j3p1jwc0yv20x1sa63bw5-source/pkgs
1.3G    /nix/.ro-store/5q1kw0svyl0j3p1jwc0yv20x1sa63bw5-source/
1.3G    total
```
