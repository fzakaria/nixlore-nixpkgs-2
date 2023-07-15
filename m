From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: fix build with clang 16
Date: Sat, 15 Jul 2023 14:14:47 +0000
Message-ID: <243558.c1636780679@nixpkgs.nixlore.dev>
In-Reply-To: <243558@nixpkgs.nixlore.dev>
References: <243558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243558#issuecomment-1636780679
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking some of the failures against master on aarch64-darwin:

* emborg fails to build;
* passExtensions.pass-import builds (also seems to build on this branch now, so maybe a transient issue);
* python3Packages.angrcli fails to build;
* python3Packages.ansible-kernel fails to build due to python3Packages.maxminddb;
* python3Packages.ansible-runner fails to build due to python3Packages.maxminddb;
* python3Packages.dvc-ssh fails to build due to python3Packages.sshfs;
* python3Packages.gpaw fails to build;
* python3Packages.sshfs fails to build (possibly due to sandboxing);
* python311Packages.osc-lib fails to build;
* python311Packages.python-heatclient fails to build due to python311Packages.osc-lib;
* python311Packages.python-ironicclient fails to build due to  python311Packages.osc-lib; and
* python311Packages.python-openstackclient fails to build due to  python311Packages.osc-lib.
