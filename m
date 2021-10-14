From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: googleearth-pro fails to start due to proj linking error
Date: Thu, 14 Oct 2021 03:22:15 +0000
Message-ID: <141239.c942911083@nixpkgs.nixlore.dev>
In-Reply-To: <141239@nixpkgs.nixlore.dev>
References: <141239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141239#issuecomment-942911083
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current package goes to some effort to use nixpkgs-provided dependencies instead of the ones bundled in the .deb. Using the bundled libraries instead makes it run correctly for me: https://github.com/squalus/nixpkgs/tree/googleearth-20211013

I haven't done the work to see which libraries are the causing the black screen problem.

I don't think there's a huge advantage in using nixpkgs-provided dependencies given the correctness problems created by doing so. Either way it's locked into using old versions of openssl, ffmpeg, gdal, and proj, so it's not like we're able to fix the security issues.
