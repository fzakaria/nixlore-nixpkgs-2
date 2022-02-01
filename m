From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TensorFlow ecosystem: `tensorflow` should never be in `propagatedBuildInputs`
Date: Tue, 01 Feb 2022 20:38:00 +0000
Message-ID: <157611.c1027265098@nixpkgs.nixlore.dev>
In-Reply-To: <157611@nixpkgs.nixlore.dev>
References: <157611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157611#issuecomment-1027265098
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I should clarify why I feel these changes are prudent. I don't want to dismantle `propagatedBuildInputs` and runtime dependencies as a concept. They have a very important place in the ecosystem, esp. packaging Python libraries. My criteria for making this change in the tensorflow and JAX worlds is that we currently let users choose between two different possible runtimes at the package level, eg. users are presented with a choice between `tensorflow` and `tensorflowWithCuda`. As long as we give users this choice, I believe that the relevant packages should "just work" as intended. However, this is not currently the case. Eg, if you run `nix-shell -p python3Packages.tensorflowWithCuda python3Packages.mask-rcnn` you will be quite surprised to find that mask-rcnn is running on the CPU, not the GPU! That's exactly what happened in https://github.com/NixOS/nixpkgs/issues/156767.

So I don't mean to suggest that we should get rid of all runtime dependencies. Only that if we give users a choice between two different runtimes, we ought to respect that choice.

On a meta note, my goal here is to make GPU-enabled deep learning "just work" on NixOS; I'm not tied to any one solution. Furthermore, I believe that there should exist exactly one "blessed" way of accomplishing this. Right now it seems users can either use overlays/`config.withCuda` or select `tensorflowWithCuda`. I think we should have a conversation around which of these solutions is going to be the official way moving forward, and then build based on that decision.
