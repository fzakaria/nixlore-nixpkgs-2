From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgpg-error fails to cross-compile
Date: Fri, 19 Jun 2020 20:50:31 +0000
Message-ID: <91016.c646855766@nixpkgs.nixlore.dev>
In-Reply-To: <91016@nixpkgs.nixlore.dev>
References: <91016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91016#issuecomment-646855766
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So work took me away from this, but the main problem might be that the script that generates the header during include was not in extra dist. There was a commit fixing this, but of course `fetchpatch` doesn't regenerate the tarball. Just fetching that file and seeing if any of the `fetchpatch` is actually needed is the next thing I'm going to try.
