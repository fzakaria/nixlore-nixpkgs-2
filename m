From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Mon, 09 May 2022 14:48:32 +0000
Message-ID: <172150.c1121202841@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#issuecomment-1121202841
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador There is no libeml that I can find, so I’m assuming you meant the Matroska-related [libebml](https://github.com/Matroska-Org/libebml), which is indeed affected. I think I’ve dealt with everything you’ve listed, but I doubt this covers all of the problematic packages.

@SuperSandro2000 The affected KDE packages all seem to be using the [ECM](https://api.kde.org/ecm/) CMake macro package, so I could deal with them all at once. But that also means we’re due a rebuild of essentially all of KDE as well, and this is the final nail in the coffin of this not going through staging in some form.
