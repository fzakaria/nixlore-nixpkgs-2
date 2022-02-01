From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TensorFlow ecosystem: `tensorflow` should never be in `propagatedBuildInputs`
Date: Tue, 01 Feb 2022 02:03:23 +0000
Message-ID: <157611.c1026407582@nixpkgs.nixlore.dev>
In-Reply-To: <157611@nixpkgs.nixlore.dev>
References: <157611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157611#issuecomment-1026407582
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer IIUC the problem with that approach is that it requires users to (re-)build the ecosystem on their own machine since cache.nixos.org does not cache packages marked unfree (everything that CUDA touches in this case). Building `tensorflowWithCuda` takes 80 vCPU-hours on the m6a family of EC2 instances. So overlays and `config.withCuda = true` are hardly usable for many users like myself.

I'm open to any different set of ways of accomplishing this as long as it is easy enough for users. But OTOH if `{ config.withCuda = true; }` is the blessed way to accomplish this, why does `tensorflowWithCuda` exist?
