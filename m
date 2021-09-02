From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Thu, 02 Sep 2021 14:50:42 +0000
Message-ID: <136402.c911770490@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#issuecomment-911770490
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure if I understand you correctly, but according to https://github.com/NixOS/nixpkgs/pull/82729#issuecomment-600062231 using a separate output for OpenCL is not easily possible.

Concerning mass rebuilds, that will only affect nixpkgs once (when this PR is merged), but after that it only requires building one additional package (`mesa_opencl`), which will be done on Hydra, so there are no mass-rebuilds necessary for users. That is because mesa is not necessarily a dependency of all packages using it (though there are exceptions, but they will still use `mesa` and not `mesa_opencl`, which should be fine). Instead, the version present at `/run/opengl-driver` is loaded dynamically because otherwise it would be impossible to use e.g. the proprietary nvidia driver without every package using hardware acceleration depending on it.

That is the case independent of what method is used to make the OpenCL support optional (separate output or different package/guards).
