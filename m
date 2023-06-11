From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: actually build and install the shared libraries version
Date: Sun, 11 Jun 2023 16:02:04 +0000
Message-ID: <237199.c1586226935@nixpkgs.nixlore.dev>
In-Reply-To: <237199@nixpkgs.nixlore.dev>
References: <237199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237199#issuecomment-1586226935
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder how all those dependents consume mupdf if it was broken...

The answer to that seems to be "via a dependency on cups-filters, which depends on the binaries only": `--with-mutool-path=${mupdf}/bin/mutool`.

The good news is that this means this PR should translate to a pretty nice closure size decrease on cups itself.
