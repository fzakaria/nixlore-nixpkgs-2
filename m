From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ekam: init at 2021-09-18
Date: Fri, 15 Oct 2021 02:34:01 +0000
Message-ID: <141064.rc729482351@nixpkgs.nixlore.dev>
In-Reply-To: <141064.patch.b31d6e6f9ae7@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev> <141064.patch.b31d6e6f9ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064#discussion_r729482351
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ekam/builder.sh b/pkgs/development/tools/build-managers/ekam/builder.sh
> @@ -0,0 +1,33 @@
> [...]
> +mkdir -p deps
> +
> +# A single capnproto test file expects to be able to write to
> +# /var/tmp.  We change it to use /tmp because /var is not available
> +# under nix-build.
> +cp -r "$capnprotoSrc" deps/capnproto
> +chmod -R u+w deps/capnproto/c++/src/kj
> +sed -i 's|/var/tmp|/tmp|g' deps/capnproto/c++/src/kj/filesystem-disk-test.c++

```suggestion
substituteInPlace deps/capnproto/c++/src/kj/filesystem-disk-test.c++ \
  --replace "/var/tmp" "/tmp"
```
