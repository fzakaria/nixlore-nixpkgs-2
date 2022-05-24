From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 24 May 2022 04:37:18 +0000
Message-ID: <158486.c1135397841@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1135397841
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We also probably don't want to rebuild `singularity` every time we adjust `singularity.conf`

We could inject the configuration from a wrapper.

IIUC, the original scenario of such configuration is to allow HPC administrators to control the permissions and behaviors of the singularity/apptainer program, and is placed inside `/usr/local/etc/apptainer` or `/etc/apptainer`.[1] As one of the selling point of Nixpkgs is privilege-free, and that Apptainer seems to be opening the path toward unprivileged build and run.[2][3]
[1] https://apptainer.org/docs/admin/main/configfiles.html
[2] https://github.com/apptainer/apptainer/issues/215
[3] https://github.com/apptainer/apptainer/issues/447
