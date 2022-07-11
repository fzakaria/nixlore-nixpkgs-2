From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa-demos is packaged "twice"
Date: Mon, 11 Jul 2022 11:56:00 +0000
Message-ID: <89109.c1180318680@nixpkgs.nixlore.dev>
In-Reply-To: <89109@nixpkgs.nixlore.dev>
References: <89109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89109#issuecomment-1180318680
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current glxinfo derivation is pretty hacky, it bypasses the build system entirely and hardcodes compilation flags and dependencies. +1 to getting rid of it. Will send a PR making it an alias.

10MB extra on systems that already carry enough stuff to need OpenGL seems like a fairly minimal cost. If someone cares I suggest they send a followup PR making glxinfo a derivation which properly subsets the files from the mesa-demos outputs.
