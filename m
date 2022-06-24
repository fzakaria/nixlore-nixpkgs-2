From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Fri, 24 Jun 2022 14:23:49 +0000
Message-ID: <158486.c1165627053@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1165627053
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to make fine grain the `patchShebangs`  part, I noticed [`internal/pkg/build/sources`](https://github.com/apptainer/apptainer/tree/main/internal/pkg/build/sources), which seems to contain the prototype of a Singularity / Apptainer "sandbox" (those *.sh). Should we patch their shebangs, too? @jbedo @SomeoneSerge 

A sandbox is a form of container, with all files extracted and editable. It can then be packaged into a Singularity / Apptainer image. `singularity-tools.buildImage` currently build images by building a container first and then convert it into an image.
