From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ParaView from 5.6.3 -> 5.8.0
Date: Fri, 29 May 2020 18:57:50 +0000
Message-ID: <89167.c636134221@nixpkgs.nixlore.dev>
In-Reply-To: <89167@nixpkgs.nixlore.dev>
References: <89167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89167#issuecomment-636134221
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think patching of $CMAKE_INSTALL_LIBDIR is necessary to have a relative path there.

You seem to be on a right path here. We do set some of the CMAKE_INSTALL_ variables to absolute paths.
https://github.com/NixOS/nixpkgs/blob/f8d9f59abe02ce97f621da24723156934a54611e/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L81
This is likely should be addressed upstream, but you could use `"-DCMAKE_INSTALL_LIBDIR=lib"` as a workaround.
