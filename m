From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build
Date: Fri, 15 Jan 2021 20:36:39 +0000
Message-ID: <109420.c761184488@nixpkgs.nixlore.dev>
In-Reply-To: <109420@nixpkgs.nixlore.dev>
References: <109420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109420#issuecomment-761184488
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes:
```
[pbb@regolith:~/proj/nixpkgs]$ git reset

[pbb@regolith:~/proj/nixpkgs]$ rg moby
pkgs/top-level/aliases.nix
364:  moby = throw "moby has been removed, merged into linuxkit in 2018.  Use linuxkit instead.";

pkgs/development/tools/buildkit/default.nix
7:  goPackagePath = "github.com/moby/buildkit";
11:    owner = "moby";
21:    homepage = "https://github.com/moby/buildkit";

pkgs/build-support/docker/stream_layered_image.py
29:[1]: https://github.com/moby/moby/blob/master/image/spec/v1.2.md
30:[2]: https://github.com/moby/moby/blob/4fb59c20a4fb54f944fe170d0ff1d00eb4a24d6f/image/spec/v1.2.md#image-json-field-descriptions

pkgs/build-support/docker/default.nix
123:    ln -sT ${docker.moby.src}/pkg/tarsum src/github.com/docker/docker/pkg/tarsum

doc/builders/images/dockertools.xml
8:  <varname>pkgs.dockerTools</varname> is a set of functions for creating and manipulating Docker images according to the <link xlink:href="https://github.com/moby/moby/blob/master/image/spec/v1.2.md#docker-image-specification-v120"> Docker Image Specification v1.2.0 </link>. Docker itself is not used to perform any of the operations done by these functions.
97:     <varname>config</varname> is used to specify the configuration of the containers that will be started off the built image in Docker. The available options are listed in the <link xlink:href="https://github.com/moby/moby/blob/master/image/spec/v1.2.md#image-json-field-descriptions"> Docker Image Specification v1.2.0 </link>.
215:      Run-time configuration of the container. A full list of the options are available at in the <link xlink:href="https://github.com/moby/moby/blob/master/image/spec/v1.2.md#image-json-field-descriptions"> Docker Image Specification v1.2.0 </link>.

pkgs/applications/virtualization/docker/default.nix
15:      , mobyRev, mobySha256
63:    moby = buildGoPackage ((optionalAttrs (stdenv.isLinux)) rec {
64:      name = "moby-${version}";
69:        owner = "moby";
70:        repo = "moby";
71:        rev = mobyRev;
72:        sha256 = mobySha256;
124:    inherit docker-runc docker-containerd docker-proxy docker-tini moby;
182:      ln -s ${moby}/bin/dockerd $out/bin/dockerd
214:  # https://github.com/moby/moby/tree/${version}/hack/dockerfile/install/*
219:    mobyRev = "v${version}";
220:    mobySha256 = "0c2zycpnwj4kh8m8xckv1raj3fx07q9bfaj46rr85jihm4p2dp5w";

[pbb@regolith:~/proj/nixpkgs]$ 
```
But I believe you are not actually building dockerTools.tarsum from the nixpkgs tree you are searching. What command did you use?
