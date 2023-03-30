From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 30 Mar 2023 16:55:27 +0000
Message-ID: <223664.c1490626620@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1490626620
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, IIIUC, with this PR we would only need to use backendStdenv when building packages with cudaSupport enabled, but we would still use vanilla stdenv for all dependencies?

Yes. We'll build with (at the time of writing) gcc11, but we'll link to the same libstdc++ we expect other nixpkgs citizens to link to. This way we should be able to co-exist within the same process's namespace

I'll repeat once again that `backendStdenv.cc.cc.lib` is lethal dangerous now. I hope we come up with a better interface
