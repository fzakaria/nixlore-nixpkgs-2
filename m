From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sat, 02 Apr 2022 03:33:34 +0000
Message-ID: <166784.c1086534544@nixpkgs.nixlore.dev>
In-Reply-To: <166784@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086534544
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if I'm doing something wrong or if this is an issue with the PR, but when I try to build pytorch with CUDA 11 on this PR I still get the error with "EmbeddingBag.cu."

This is bc you're overriding pytorch with CUDA 11, which as of yet does not work. Once staging gets merged into master, we'll get the newer pytorch version, v1.11.0, which will be building with CUDA 11 by default. As to why the current pytorch version does not build successfully with CUDA 11, I have no idea unfortunately. It's very finicky to build :/
