From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Thu, 13 Jul 2023 14:35:40 +0000
Message-ID: <240333.c1634359882@nixpkgs.nixlore.dev>
In-Reply-To: <240333@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#issuecomment-1634359882
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ### test the output artifact
> 
> I have not done anything with the `.so` file yet that falls out of the build right now. We should manually verify that the final artifact is working, add tests or make Bazel run tests.

I ran the `benchmark_model` binary with some random model, which shows me that the produced artifacts are working.

> ### add options to optimize the output
> 
> Should we tell Bazel more about the target, like which instruction set extensions to target?

Running `benchmark_model` and comparing with TensorFlow Lite 2.5.0 from current nixpkgs I saw inference performance improve, but a larger memory footprint and a much larger initialization time, so performance does not look broken to me, which should be good enough for now.

> ### merge with the regular tensorflow package
> 
> It might make sense for tensorfow-lite to live on as a configuration of the regular Bazel-based build of Tensorflow right away or later on. I am not sure if that would be a good/better approach than having a completely different package. Feedback on this is welcome especially by people who have contributed to or work a lot with this or the regular Tensorflow package.

I think this should stay as is for now untli somone offers an opinion on it.
