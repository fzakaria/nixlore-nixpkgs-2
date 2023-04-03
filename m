From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beat singularity-tools up to shape
Date: Mon, 03 Apr 2023 18:57:12 +0000
Message-ID: <177908.c1494818603@nixpkgs.nixlore.dev>
In-Reply-To: <177908@nixpkgs.nixlore.dev>
References: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-1494818603
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, I was meaning to ask, why do we have to `runInLinuxVM`?

It was not until last year that the unprivileged image-building workflow started to be implemented in the Apptainer project. The program used to assert `UID == 0` when building the image.

We are closed to the unprivileged image generation with Apptainer. The remaining obstacle is its use of `/var/apptainer/mnt/session` as the container mount point.

See https://github.com/apptainer/apptainer/issues/215

Sylabs's Singularity fork seems to have caught up some progress in unprivileged image build, but it still expects a bunch of top-level directories `/var/singularity/mnt/{container,final,overlay,session,source}`, IIRC.
