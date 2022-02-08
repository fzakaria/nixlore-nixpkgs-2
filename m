From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: build-support.dockerTools: fix `buildTools` not inheriting configs from `fromImage`
Date: Tue, 08 Feb 2022 10:35:23 +0000
Message-ID: <112105.c1032458313@nixpkgs.nixlore.dev>
In-Reply-To: <112105@nixpkgs.nixlore.dev>
References: <112105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112105#issuecomment-1032458313
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The spec doesn't specify an ordering for the [manifest list](https://docs.docker.com/registry/spec/manifest-v2-2/#manifest-list). Instead, it seems like we need to pick the right image based on its platform:
> 
> > The manifest list is the “fat manifest” which points to specific image manifests for one or more platforms.
> 
> We'll need some test cases for this functionality in `nixosTests.docker-tools`.
> 
> @GrahamcOfBorg test docker-tools

The image follows this specification https://github.com/moby/moby/blob/master/image/spec/v1.2.md, whereas the other is the OCI image spec (as far as I can see)...
