From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Fri, 10 Nov 2023 01:54:05 +0000
Message-ID: <256230.c1804954371@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1804954371
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just realized that the defaults for `"opengl"` are broken at least in case of NVidia, because libglvnd will probably eventually load libGL and libgbm from the NVidia driver, and some of those would open libnvidia-ml.so, and at least that one would try to access something like `/dev/nvidiactl`, I don't recall

I should delete `"opengl"`. I think `"opengl"` is a reasonable feature for a derivtaion to ask for, but we can't implement the defaults without inferring what kind of co-processor the end-user has got
