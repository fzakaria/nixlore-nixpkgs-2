From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Wed, 18 Jan 2023 03:22:43 +0000
Message-ID: <206495.c1386429035@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1386429035
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is indeed [specified](https://github.com/NixOS/nixpkgs/pull/206495/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R32483-R32492) to use the EGL version of GLEW and a special version of wxWidgets with WebRequests and private fonts enabled.[^1] When you specify a dependency, the resulting executables have their runpaths pinned to that specific version of dependency (e.g., `/nix/store/83gnq2f6h1jw2n7fndjjfgf50gf4894i-wxwidgets-3.1.5`). Everything is pinned and global libraries simply do not exist (no `/lib` or `/usr/lib`).

You can `curl.overrideAttrs ({ patches ? [], ... }: { patches = patches ++ [ ./my.patch ]; })` and it evaluates to a patched version of curl that gets installed to a path that doesn't affect any other curl in the system. It's all functional and I invite you to give it a try :smile: 

Because each build happens in a clean sandbox without network access, it's difficult to use the vendored deps and we generally avoid doing so unless necessary. Regarding the wxWidgets patches, I don't immediately see a need from a quick glance but if we do, we _can_ easily add them (see example above).

[^1]: Yes, I do need to remove the commented out `withEGL = false` override...
