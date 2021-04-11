From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Sun, 11 Apr 2021 16:45:49 +0000
Message-ID: <118018.c817336614@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#issuecomment-817336614
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into the multi-arch images a bit more, I don't know for sure yet but it looks like it requires image [manifest version 2](https://docs.docker.com/registry/spec/manifest-v2-2/) but the docker images generated in nixpkgs follow the [manifest version 1.2 format](https://github.com/moby/moby/blob/master/image/spec/v1.2.md#combined-image-json--filesystem-changeset-format).

As far as I can tell the version 2 manifest would replace the `<hash>.json` files referenced by the `"Config"` field in the top-level `manifest.json`. Nonetheless, I think it'd be better to implement that in a different PR, especially since `docker save` outputs the version 1.2 format on my system:
```console
$ docker --version
Docker version 20.10.2, build v20.10.2
```
