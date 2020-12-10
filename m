From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: init at 0.2.0
Date: Thu, 10 Dec 2020 19:42:39 +0000
Message-ID: <106546.c742751873@nixpkgs.nixlore.dev>
In-Reply-To: <106546@nixpkgs.nixlore.dev>
References: <106546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106546#issuecomment-742751873
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > I'm not sure why `podman` and `cri-o` can get away with `cni-plugins` just being arguments & not even in the PATH.

Both get `cni-plugins` from their module, the wrappers are only used for things they can find in `$PATH` without needing to set any config. We could set the path to `cni-plugins` in the wrapper but neither of them will work without enabling the module (or doing some manual setup on non-NixOS) anyway.
