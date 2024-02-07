From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Wed, 07 Feb 2024 17:24:21 +0000
Message-ID: <258392.rc1481836351@nixpkgs.nixlore.dev>
In-Reply-To: <258392.patch.3392575c4008@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev> <258392.patch.3392575c4008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#discussion_r1481836351
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/0001-eigen-allow-dependency-injection.patch b/pkgs/development/libraries/onnxruntime/0001-eigen-allow-dependency-injection.patch

This could've been a smaller diff. The real change is that we add `FIND_PACKAGE_ARGS` everywhere, and later 1) alias `eigen` (abused by onnxruntime) to `Eigen3::Eigen` (declared by eigen), 2) set something_INCLUDE_DIRS (abused by onnxruntime) because apparently they don't even consistently use `eigen` as a target, 3) replace the low-level `Populate` (never to be used) with the higher-level `MakeAvailable`

The 2nd item could be done in a cleaner manner by querying stuff about the `Eigen3::Eigen` target but honestly not worth thinking over, because we should open an issue upstream
