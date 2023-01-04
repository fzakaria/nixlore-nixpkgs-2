From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Wed, 04 Jan 2023 18:18:15 +0000
Message-ID: <189582.c1371265964@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1371265964
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ghlibtexpdf' from file './justenoughlibtexpdf.so': dlopen(./justenoughlibtexpd

Hmm, maybe. We have `${SHARED_LIB_EXT}` already in use elsewhere. At the same time that error is on the second build with the patch back in place and might be it is just trying to patch the wrong file. On the first build at least the error is different and generated from Lua. The Lua doesn't include any extension at all and uses its platform knowledge to find modules. The error message shows dynlib extentions were tried.
