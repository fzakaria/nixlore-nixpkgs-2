From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 22.04.5 -> 22.10.4
Date: Wed, 11 Jan 2023 00:18:25 +0000
Message-ID: <195835.c1378067660@nixpkgs.nixlore.dev>
In-Reply-To: <195835@nixpkgs.nixlore.dev>
References: <195835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195835#issuecomment-1378067660
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saw this on reddit, so let's get it over the finishing line. And I do have write access, so once this is all good we can get it merged.

Couple of things:

1. with the change to .4, the sha256 needs to change
2. the way to properly package nextflow is to fetch the source, patch the various script headers and then build it using our existing java build infrastructure. I suggest you have a look at that after this PR. We have `patchShebangs` for handling script headers in bulk.
3. minor nitpick: with `install -Dm555 $src $out/bin/nextflow` you don't need to create the directory first
4. the previous mkDerivation invocation had some blank lines to make it easier to read, please restore that   
5. if others need to be added to the list of maintainers, please do so
   
Has anyone heard anything from the original maintainer?
