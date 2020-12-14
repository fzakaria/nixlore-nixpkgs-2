From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: add option for OptiX
Date: Mon, 14 Dec 2020 18:54:32 +0000
Message-ID: <106888.c744640083@nixpkgs.nixlore.dev>
In-Reply-To: <106888@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888#issuecomment-744640083
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this. I'm wondering if it would be a good idea to remove the `optixSupport` option entirely and just have it controlled by `cudaSupport`, as

- OptiX is now supported on most recent NVIDIA GPUs (instead of just Turing and later),
- It would be one less option to enable, and
- It would prevent people from enabling OptiX support without enabling CUDA support.

I don't feel very strongly about it, but if it seems like a good idea to keep the option, then maybe we should consider having it follow `cudaSupport` by default (making it opt-out instead of opt-in) and/or ensuring that it can't be enabled without enabling `cudaSupport` as well.
