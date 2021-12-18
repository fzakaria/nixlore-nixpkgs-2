From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Sat, 18 Dec 2021 22:55:19 +0000
Message-ID: <138386.c997296293@nixpkgs.nixlore.dev>
In-Reply-To: <138386@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#issuecomment-997296293
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IBM published another update yesterday: tsm-client 8.1.13.1 contains a fix with respect to the log4j vulnerability.  I pushed a new branch with the following changes:

* Rebased onto fresh `nixos-unstable` (03ec468b14067729a285c2c7cfa7b9434a04816c)
* Add a test derivation for the command line interface client and a nixos vm test to test the GUI and the `tsm-client` module.  Sadly, we cannot test the core functionality automatically as it requires access to a TSM server.  But the tests introduced here significantly reduce the testing burden for each update.
* Pick rpm-based source package instead of deb-based source package to build the package.
  While looking for the new version's files on IBMs file server, I observed that IBM publishes their Linux-variant in two flavors: One "generic" (rpm files inside a tar file), and an "Ubuntu" flavor (deb files inside a tar file).  Up to now, the nixpkgs build recipe used the Ubuntu flavor as source of the `tsm-client` package.
  Apparently, updates that only increase the fourth number of the version string *are not published as "Ubuntu" flavor* by IBM.  I made this observation by browsing the IBM file server.  Consequently, we have to switch to using the generic (rpm-based) archive as source for the `tsm-client` package.  This seems to be the only way to package the newest version `8.1.13.1`.
  Practically, the results seems to be the same.  I compared the file lists of the resulting packages and the differences are only marginal and appear to not touch any functionality.  See the commit message for a list of differences.  However, the rpm-based flavor also brings a huge load of files that probably form some kind of "plugin" of the `tsm-client` which is not included in the deb-based flavor.  I opted to skip this plugin as it wasn't contained in the past (see again in the commit message for more detailed thoughts on this).
* Update to newest version 8.1.13.1, which hopefully fixes the log4j vulnerability in the `tsm-client` package: [IBM Security Bulletin](https://www.ibm.com/support/pages/node/6527080)

The new automated tests pass for the new version.  I also tested the command line interface (executed on a NixOS 21.05 machine) with a real TSM-server, without any problems.  I will push corresponding updates to the backport pull requests shortly.

Note that while I considered to squash the rpm and the update commits with previous commits in the branch, I opted to keep them as separate commits (so we have an "update to 8.1.13.0" commit and an "update to 8.1.13.1" commit) in order to keep them easily revertable.  I hope these commits don't cause any trouble, but the rpm-based commit feels like a significant change, so it shouldn't be hidden in another commit.

Dear @SuperSandro2000 and @aanderse, I'm sorry for this pull request growing larger and larger with time.  I guess IBM is currently also working hard to get all log4j-related problems solved.  Thanks for your support and your valuable hints, I really appreciate the time you invest in helping me getting this code in shape!
