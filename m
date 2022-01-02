From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Sun, 02 Jan 2022 19:23:12 +0000
Message-ID: <148006.c1003762810@nixpkgs.nixlore.dev>
In-Reply-To: <148006@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#issuecomment-1003762810
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a few plugins locally that I hadn't pushed to nixpkgs; I just opened https://github.com/NixOS/nixpkgs/pull/153244 to get them in.

But, one of them doesn't work with this PR.  I think it's due to a whitespace issue.
```
$ nix-build -I nixpkgs=$(pwd) -E 'with import <nixpkgs> {}; with pkgs.eclipses; eclipseWithPlugins { eclipse = eclipse-platform; plugins = [ plugins.mat ]; }' -K
...
Unknown option Analyzer. Use -help for a list of known options.
There were errors. See log file: /build/configuration/1641151187969.log

$ grep Analyzer /tmp/nix-build-eclipse-platform-4.22.drv-0/configuration/1641151187969.log --color
Framework arguments:  -application org.eclipse.equinox.p2.director -destination /nix/store/6zia9d3k5gxn3agl1xkssfmv46lyaxcy-eclipse-platform-4.22/eclipse -repository file:/nix/store/vspm6lm42bs9scfbh9gky03mybgpd576-eclipse-plugin-mat-1.9.1 -installIU 201908260659.Memory Analyzer IDE,201908260659.Memory Analyzer RCP,org.eclipse.mat.api,org.eclipse.mat.chart,org.eclipse.mat.chart.feature.feature.group,org.eclipse.mat.chart.feature.feature.jar,org.eclipse.mat.chart.ui,org.eclipse.mat.dtfj,org.eclipse.mat.feature.feature.group,org.eclipse.mat.feature.feature.jar,org.eclipse.mat.hprof,org.eclipse.mat.ibmdumps,org.eclipse.mat.jdt,org.eclipse.mat.jruby.resolver,org.eclipse.mat.parser,org.eclipse.mat.report,org.eclipse.mat.ui,org.eclipse.mat.ui.help,org.eclipse.mat.ui.rcp,org.eclipse.mat.ui.rcp.feature.feature.group,org.eclipse.mat.ui.rcp.feature.feature.jar,org.eclipse.mat.ui.rcp.feature_root,org.eclipse.mat.ui.rcp.feature_root.gtk.linux.ppc64,org.eclipse.mat.ui.rcp.feature_root.gtk.linux.x86,org.eclipse.mat.ui.rcp.feature_root.gtk.linux.x86_64,org.eclipse.mat.ui.rcp.feature_root.win32.win32.x86,org.eclipse.mat.ui.rcp.feature_root.win32.win32.x86_64, -tag AddIUs
Command-line arguments:  -os linux -ws gtk -arch x86_64 -application org.eclipse.equinox.p2.director -destination /nix/store/6zia9d3k5gxn3agl1xkssfmv46lyaxcy-eclipse-platform-4.22/eclipse -repository file:/nix/store/vspm6lm42bs9scfbh9gky03mybgpd576-eclipse-plugin-mat-1.9.1 -installIU 201908260659.Memory Analyzer IDE,201908260659.Memory Analyzer RCP,org.eclipse.mat.api,org.eclipse.mat.chart,org.eclipse.mat.chart.feature.feature.group,org.eclipse.mat.chart.feature.feature.jar,org.eclipse.mat.chart.ui,org.eclipse.mat.dtfj,org.eclipse.mat.feature.feature.group,org.eclipse.mat.feature.feature.jar,org.eclipse.mat.hprof,org.eclipse.mat.ibmdumps,org.eclipse.mat.jdt,org.eclipse.mat.jruby.resolver,org.eclipse.mat.parser,org.eclipse.mat.report,org.eclipse.mat.ui,org.eclipse.mat.ui.help,org.eclipse.mat.ui.rcp,org.eclipse.mat.ui.rcp.feature.feature.group,org.eclipse.mat.ui.rcp.feature.feature.jar,org.eclipse.mat.ui.rcp.feature_root,org.eclipse.mat.ui.rcp.feature_root.gtk.linux.ppc64,org.eclipse.mat.ui.rcp.feature_root.gtk.linux.x86,org.eclipse.mat.ui.rcp.feature_root.gtk.linux.x86_64,org.eclipse.mat.ui.rcp.feature_root.win32.win32.x86,org.eclipse.mat.ui.rcp.feature_root.win32.win32.x86_64, -tag AddIUs
!MESSAGE Unknown option Analyzer. Use -help for a list of known options.
```
Note that the comma-separated list supplied to the `-installIU` option starts like:
```
201908260659.Memory Analyzer IDE,201908260659.Memory Analyzer RCP,org.eclipse.mat.api,org.eclipse.mat.chart
```
and I'm guessing the spaces in `Memory Analyzer IDE` and `Memory Analyzer RCP` are confusing it.
