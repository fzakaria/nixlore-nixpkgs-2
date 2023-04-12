From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 12 Apr 2023 06:18:24 +0000
Message-ID: <225513.c1504724040@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1504724040
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, thanks! The automatic scan would be amazing, but maybe also a bit overkill as a solution.

Last question, is there a reason you don't `set-default` `JULIA_DEPOT_PATH` to `$HOME/.julia` (mind though that I am not sure whether it is possible to use makeWrapper because we need `$HOME` in `"` not `'`?

To make it slightly more clear, why not add this line as the first line of the wrapper:
`export JULIA_DEPOT_PATH=${JULIA_DEPOT_PATH-"$HOME/.julia"}`
