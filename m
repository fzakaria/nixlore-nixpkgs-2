From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sun, 25 Jun 2023 18:43:22 +0000
Message-ID: <225513.c1606214327@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1606214327
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using BuildFHS doesn't mean you can solve the artifacts completely. You must set the correct version for an artifact, such as Pango, libxx, but that depends on your nixpkgs' channel version/date.

While that's in principle true, all Julia packages only assume a small number of libraries (like glibc on Linux) to be present on the user system. All other libraries are distributed as JLL https://docs.binarybuilder.org/dev/jll/. In fact avoiding the problem you mention is one purpose of artifacts. Of course, if you don't want to use julia artifacts, but local versions of the libraries, then you'll have to make sure you provide the right version.
