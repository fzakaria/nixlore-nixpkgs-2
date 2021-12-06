From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Mon, 06 Dec 2021 18:18:45 +0000
Message-ID: <138386.c987033809@nixpkgs.nixlore.dev>
In-Reply-To: <138386@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#issuecomment-987033809
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again, @SuperSandro2000 .  I pushed a new branch with these updates:

* rebased onto fresh `nixos-unstable` channel branch 6daa4a5c045d40e6eae60a3b6e427e8700f1c07f
* source download URL is assembled from the version number string (see comment above)
* Java GUI is controlled with the new package option `enableGui` instead of setting `jdk8` to `null` (see comment above)
* define `meta.mainProgram`
* employ the new option type `nonEmptyStr`, introduced in a3c5f0cba8fa9c4d9782ef83757be6e4028f54b7

Tested again:

* `dsmc` from the `tsm-client` package builds fine.  It connects to the server and uploads files (tested within an NixOS 21.05 machine).
* A NixOS installation that is assembled from the new branch with the `tsm-backup` module enabled builds fine.  It calls the `dsmc` binary from the systemd service file as expected. (Could not test further as the test machine has no access to a TSM server.)
