From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Thu, 08 Apr 2021 21:14:48 +0000
Message-ID: <118479.c816208040@nixpkgs.nixlore.dev>
In-Reply-To: <118479@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#issuecomment-816208040
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for setting up the jobset!  [Compared to trunk](https://hydra.nixos.org/eval/1661526?compare=trunk&full=1#tabs-now-fail), there are indeed quite a few unrelated new failures.  These seem to be mostly python packages.

There were two packages (wayfire, and trilium-desktop) that were missing a dependency on mesa (for the EGL and libgbm, resp.).  I've fixed these plus two additional packages that were missing graphics-related dependencies.  (I didn't check, but they were probably broken before.)
