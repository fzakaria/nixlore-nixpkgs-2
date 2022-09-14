From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacker unable to unpack some in-the-wild tarballs
Date: Wed, 14 Sep 2022 02:06:35 +0000
Message-ID: <191137.c1246138114@nixpkgs.nixlore.dev>
In-Reply-To: <191137@nixpkgs.nixlore.dev>
References: <191137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191137#issuecomment-1246138114
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error caused by `package/.github`, `package/dist`, `package/website`, .. directories are created with permissions which prevents creating files inside.
That is clearly a `gnutar` bug - it should set relaxed permission for unpacking time.
But taking into account the age of that software it is unlikely to be fixed upstream, so a modern replacement or fallback would be desired.
