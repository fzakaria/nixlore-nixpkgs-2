From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Mon, 03 Jan 2022 00:52:51 +0000
Message-ID: <148006.c1003810989@nixpkgs.nixlore.dev>
In-Reply-To: <148006@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#issuecomment-1003810989
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, and if I instead try to install the MAT plugin on top of `eclipse-jee`, it satisfies that dependency but then fails on another one:
```
$ nix-build -I nixpkgs=$(pwd) -E 'with import <nixpkgs> {}; with pkgs.eclipses; eclipseWithPlugins { eclipse = eclipse-jee; plugins = [ plugins.mat ]; }' -K
...
Installation failed.
Cannot complete the install because one or more required items could not be found.
        Software being installed: Memory Analyzer for Eclipse IDE 1.0.0.47Y3cLT2nh7E7Ag7cEU7UQg (201908260659.Memory Analyzer IDE 1.0.0.47Y3cLT2nh7E7Ag7cEU7UQg)
        Missing requirement: Memory Analyzer (Charts) [optional] 1.9.1.201908260659 (org.eclipse.mat.chart.feature.feature.group 1.9.1.201908260659) requires 'org.eclipse.equinox.p2.iu; org.eclipse.birt.chart.engine 2.3.0' but it could not be found
        Cannot satisfy dependency:
                From: Memory Analyzer for Eclipse IDE 1.0.0.47Y3cLT2nh7E7Ag7cEU7UQg (201908260659.Memory Analyzer IDE 1.0.0.47Y3cLT2nh7E7Ag7cEU7UQg)
                To: org.eclipse.equinox.p2.iu; org.eclipse.mat.chart.feature.feature.group [1.9.1.201908260659,1.9.1.201908260659]
```
But, it says it's an optional dependency ... so should it really be failing?
