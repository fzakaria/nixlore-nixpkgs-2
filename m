From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootcint not available
Date: Thu, 09 Mar 2023 22:42:58 +0000
Message-ID: <220160.c1462927773@nixpkgs.nixlore.dev>
In-Reply-To: <220160@nixpkgs.nixlore.dev>
References: <220160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220160#issuecomment-1462927773
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be related to the operating system? I am on macOS.

It's reproducible on Linux, so no.

> Didn't we enable gnu directories since then?

@veprbl Oops! You're right.

Build result
<pre>
$ nix build --no-link .?rev=c1027175c1cd3fa4c903e340dc7b75768ff99ede#root

$ nix path-info .?rev=c1027175c1cd3fa4c903e340dc7b75768ff99ede#root
/nix/store/kkvb829yd3sr4fbs8r0nw6w93m82fwa6-root-6.26.10

$ ls /nix/store/kkvb829yd3sr4fbs8r0nw6w93m82fwa6-root-6.26.10
bin  etc  include  lib  nix-support  share

$ ls /nix/store/kkvb829yd3sr4fbs8r0nw6w93m82fwa6-root-6.26.10/bin/
hadd                proofserv      root        root-config   rooteventselector  rootmkdir   rootn.exe  roots         setxrd.csh    thisroot.fish
hist2workspace      proofserv.exe  rootbrowse  rootcp        root.exe           rootmv      rootprint  roots.exe     setxrd.sh     thisroot.sh
prepareHistFactory  rmkdepend      rootcling   rootdrawtree  rootls             rootnb.exe  rootrm     rootslimtree  thisroot.csh  xpdtest

$ nix path-info .?rev=13e43fc0bc527373f50cbf9fb802c0da7d56ab81#root
this path will be fetched (117.65 MiB download, 424.13 MiB unpacked):
  /nix/store/ngkpxibxzjhb2k6kgmz0dzcrbij5ma27-root-6.26.10
error: path '/nix/store/ngkpxibxzjhb2k6kgmz0dzcrbij5ma27-root-6.26.10' is not valid

$ nix build --no-link .?rev=13e43fc0bc527373f50cbf9fb802c0da7d56ab81#root

$ ls /nix/store/ngkpxibxzjhb2k6kgmz0dzcrbij5ma27-root-6.26.10/bin/
genreflex           proofserv      rootbrowse   rootcp             rootls      rootn.exe  roots.exe     thisroot.csh
hadd                proofserv.exe  rootcint     rootdrawtree       rootmkdir   rootprint  rootslimtree  thisroot.fish
hist2workspace      rmkdepend      rootcling    rooteventselector  rootmv      rootrm     setxrd.csh    thisroot.sh
prepareHistFactory  root           root-config  root.exe           rootnb.exe  roots      setxrd.sh     xpdtest

$ ls /nix/store/ngkpxibxzjhb2k6kgmz0dzcrbij5ma27-root-6.26.10
bin  cmake  config  emacs  etc  fonts  geom  icons  include  js  lib  macros  nix-support  share  tutorials
</pre>

I think it's an upstream issue anyway.

> I tested to install root from scratch and rootcint is also present in the install directory.

@rtesse I guess it will no longer be there when building with the `-Dgnuinstall=ON` CMake flag.

I think it's an upstream issue / upstream decision anyway. Nevertheless, we can work around by providing a symbolic link or just `cp $out/bin/{rootcling,rootcint}`.
