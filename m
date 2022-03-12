From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Sat, 12 Mar 2022 15:14:54 +0000
Message-ID: <153542.c1065900241@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#issuecomment-1065900241
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some other issues I'm still investigating; in particular, compute-sanitizer seems to be broken (fails to attach to the process it's supposed to check).

This seems to be solved by setting `LD_LIBRARY_PATH=/run/opengl-driver/lib`. I wonder if it'd make sense to use `addOpenGLRunpath` in `postFixup` to remove the need for setting this?
