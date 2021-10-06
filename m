From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Wed, 06 Oct 2021 23:05:11 +0000
Message-ID: <140383.c937308393@nixpkgs.nixlore.dev>
In-Reply-To: <140383@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#issuecomment-937308393
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I run the script I get this failure:
> 
> ```
> [0.0 MiB DL]
> error: unable to download 'https://downloads.sourceforge.net/sourceforge/expat/expat-2.2.9.tar.bz2': HTTP error 404
> ```
> 
> but on the other hand I get a lot more dependencies pulled in than are in your `sources.nix` what’s up with that?

It seems expat moved to Github a while ago https://github.com/libexpat/libexpat. However, some sources are not necessary for this package, like expat. So I removed them manually. I've explained that in the commit message.

> When I run this script it outputs the `sources.nix` to the nixpkgs root, shouldn‘t it update the current file in place?

Right. I documented that in the commit message. I haven't found any solution to make the script aware and using the specific local nixpkgs repository without calling `nix-build .` from the root directory. So the script requires to be run from the root directory from nixpkgs or from the package directory. I don't like the latter, since it requires using a relative path so that nix-build can be used on that nixpkgs repository. If the directory level of the package changes for some reason, then this needs to be adjusted. So I rather run the script from the root directory and move sources.nix to the package directory.
