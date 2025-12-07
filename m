From: "mbleichner" <mbleichner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Sun, 07 Dec 2025 13:17:47 +0000
Message-ID: <126590.c3622048673@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-3622048673
X-GitHub-Login: mbleichner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deduplicating the variables won't help. I already tried that.

The issue comes from plasma having to scan too many directories. A "conventional" distro only has to scan /usr/share, whereas NixOS has to scan a ton of directories coming from a multitude of other packages.

Deduplicating the variable values will avoid double-scanning the same directory, but will not yield performance anywhere near my (hacky) workaround.
