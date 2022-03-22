From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Tue, 22 Mar 2022 15:30:31 +0000
Message-ID: <164333.c1075328070@nixpkgs.nixlore.dev>
In-Reply-To: <164333@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#issuecomment-1075328070
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry the verification took longer than I expected. I spent my time solving the issue of `CUDAQ[]` returning `False`. It is about a particular situation we have to treat: the NVIDIA libraries provided as `nvidia_x11` and `cudatoolkit` must be on par with the driver used by the system. Or reversely, the driver of the system must be at least able to support the provided libraries. Otherwise, CUDALink will be unusable even if `InstallCUDA[]` shows success.

I do not seem to find a compatibility check of `cudatoolkit`, `nvidia_x11`, and the driver in nixpkgs' tree. Perhaps we should install a new derivation entry in `all-packages` to avoid the user accidentally choosing an unusable combination of such arguments.

Ping @veprbl for insight on this.
