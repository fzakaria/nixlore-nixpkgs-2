From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.black: raise ulimit during checkPhase
Date: Sat, 12 Nov 2022 11:13:24 +0000
Message-ID: <200742.c1312456394@nixpkgs.nixlore.dev>
In-Reply-To: <200742@nixpkgs.nixlore.dev>
References: <200742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200742#issuecomment-1312456394
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had similar issues with `polaris` on x86_64-linux when the build host is also doing other tasks. The same fix worked there, both locally and on hydra. As i understand it, any spawned process inherits the spent ulimit of the parent process, and `ulimit` resets it.
