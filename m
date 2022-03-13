From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Sun, 13 Mar 2022 05:29:02 +0000
Message-ID: <153542.c1066029938@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#issuecomment-1066029938
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be solved by setting `LD_LIBRARY_PATH=/run/opengl-driver/lib`. I wonder if it'd make sense to use `addOpenGLRunpath` in `postFixup` to remove the need for setting this?

Thanks for debugging! Yeah, we should absolutely do that. That's the canonical thing to do in these cases AFAIU. 

Not immediately relevant but note that `addOpenGLRunpath` will be renamed soon: https://github.com/NixOS/nixpkgs/pull/158079.
