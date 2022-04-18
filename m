From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Mon, 18 Apr 2022 16:28:43 +0000
Message-ID: <168748.c1101544916@nixpkgs.nixlore.dev>
In-Reply-To: <168748@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#issuecomment-1101544916
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the warnings, rebased and squashed the branch to remove the noise, fixed an error with `cudnn_7_6_5` that I only noticed with `nixpkgs-review`.

It seems the full `nixpkgs-review` is going to take ages (triggered tensorflow, jaxlib, caffe, etc).
I think I may have broken `katago` - it may have relied on cudnn's `propagatedBuildInputs`.
I'll see if I can fix it quick, or if I should mark it as conditionally broken


EDIT: actually why, I'll just give katago the old cudatoolkit in `buildInputs`
EDIT2: now katago finds cuda compiler just fine, but otherwise it was broken on master anyway
