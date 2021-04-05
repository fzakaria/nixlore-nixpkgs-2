From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Mon, 05 Apr 2021 08:59:27 +0000
Message-ID: <118018.c813286370@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#issuecomment-813286370
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I created a tarball consisting of two images for different architectures `[musl64, aarch64]`, each with the image and tag `hello-cross:latest`. This is the output I get after loading the tarball and running the `hello-cross:latest` image:
```console
$ docker load < ./result
The image hello-cross:latest already exists, renaming the old one with ID sha256:60289b88add7213b27bf7434c55819769eb96ac23265094894df9d5a7224af3e to empty string
Loaded image: hello-cross:latest
The image hello-cross:latest already exists, renaming the old one with ID sha256:b3bda3d5851a534c8ff91b674b92ac82d1d65584e109ac3d272ee66de773db51 to empty string
Loaded image: hello-cross:latest
```
```console
$ docker run hello-cross:latest hello
WARNING: The requested image's platform (linux/arm64) does not match the detected host platform (linux/amd64) and no specific platform was requested
standard_init_linux.go:219: exec user process caused: no such file or directory
```
Hence, the multi-arch image didn't work  and it picked up the arm image despite the musl64 image being runnable on my system.
