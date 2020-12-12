From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage uses wrong architecture
Date: Sat, 12 Dec 2020 01:23:18 +0000
Message-ID: <106695.c743584918@nixpkgs.nixlore.dev>
In-Reply-To: <106695@nixpkgs.nixlore.dev>
References: <106695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106695#issuecomment-743584918
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Docker Image Specification v1.2](https://github.com/moby/moby/blob/master/image/spec/v1.2.md#image-json-field-descriptions) specification is a bit loose, but the examples given all follow `GOOS` and `GOARCH`.

If we take a look at the [OCI Image Configuration](https://github.com/opencontainers/image-spec/blob/master/config.md#properties) specification, the fields should be `GOOS` and `GOARCH`.

Every officiall and semi-official image I've looked at, included the pre-multiarch manifest "legacy" images referenced at https://github.com/docker-library/official-images#architectures-other-than-amd64 follow this pattern.
