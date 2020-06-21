From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Sun, 21 Jun 2020 00:33:05 +0000
Message-ID: <91084.c647061856@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-647061856
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess there aren't really any user-facing changes are there? 

`buildLayeredImage` is not supposed to have any user-facing change, except the `uid` and `gid` omission Steve mentioned above (which are already not covered by the existing docs). However, it might be useful to mention the new `streamLayeredImage` function alongside with commands like:

```
$(nix-build) | docker load
$(nix-build) | gzip --fast | skopeo copy docker-archive:/dev/stdin docker://some_docker_registry/myimage:tag
```

since they avoid realizing the image tarball in the Nix store, which is desirable in some cases.
