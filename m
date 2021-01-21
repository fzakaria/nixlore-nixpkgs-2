From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Thu, 21 Jan 2021 17:38:02 +0000
Message-ID: <100655.c764818075@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-764818075
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we do implement the environment variable lookup, falling back to the hard-coded value, approximately as per the spec. In some places we don't match the basedir spec exactly, because we're faithfully following what the Vulkan loader does, and it doesn't entirely follow the spec itself. I opened issues on the Vulkan loader, but I haven't had a chance to fix their implementation yet, and until that happens, it's more important that we match the Vulkan loader than that we follow the spec.

However, when using a graphics stack from a sysroot other than the environment in which pressure-vessel-wrap is running (as in @LuigiPiucco's work), it isn't obvious that the environment variables are even meaningful: they can easily point to paths that are right for the current execution environment, but wrong, or even harmful, for that sysroot. At the moment we obey them anyway, but arguably we shouldn't - which would mean we would fall back to the values (some of them dynamic, some of them hard-coded) that are used in the absence of environment variables.

I'm hoping that we can end up with a solution where pressure-vessel-wrap uses precisely the graphics stack from the bwrap environment in which Steam is run, which would mean fewer layers to confuse us; but perhaps there's some reason why that isn't possible.
