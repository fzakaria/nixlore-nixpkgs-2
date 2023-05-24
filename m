From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: always build documentation on Linux
Date: Wed, 24 May 2023 19:32:39 +0000
Message-ID: <233836.c1561818369@nixpkgs.nixlore.dev>
In-Reply-To: <233836@nixpkgs.nixlore.dev>
References: <233836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233836#issuecomment-1561818369
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel the title avrdude: repair documentation is dishonest.

The build of the documentation is currently broken because the attribute `texLive` does not exist ( anymore ?). You can try it out for yourself:
```
$ nix-build -E "with import <nixpkgs> {}; avrdude.override { docSupport=true; }"
error: assertion '(docSupport -> (((texLive != null) && (texinfo != null)) && (texi2html != null)))' failed

       at /nix/store/p2w4q9vzlr8cqkqx5siim70jk5gq4bld-source/pkgs/development/embedded/avrdude/default.nix:6:1:

            5|
            6| assert docSupport -> texLive != null && texinfo != null && texi2html != null;
             | ^
            7|
```
> And since docSupport was disabled by default due to being "a big dependency" (as commented in the Nix file), I think it requires some justification to change the default.

The way it is now, apart from being broken, is that texlive is in `buildInputs` , making it a runtime dependency. I have placed texlive into `nativeBuildInputs`, making it a buildtime dependency. I would argue, that this increase in build-time dependency would justify, that hydra is building the pdf for all users, but of course I can hide it behind a flag again.
