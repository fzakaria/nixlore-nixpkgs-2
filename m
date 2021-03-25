From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amdgpu: remove
Date: Thu, 25 Mar 2021 23:47:00 +0000
Message-ID: <117519.c807750818@nixpkgs.nixlore.dev>
In-Reply-To: <117519@nixpkgs.nixlore.dev>
References: <117519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117519#issuecomment-807750818
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some GPUs that support radeon and amdgpu so the module was added to make sure that radeon is not used. I don't know if this is still necessary for these GPUs to prefer amdgpu. I assume that if the radeon driver is loaded first that they will still operate. https://wiki.archlinux.org/index.php/AMDGPU#Enable_Southern_Islands_(SI)_and_Sea_Islands_(CIK)_support

This module does break X for radeon users right now. Maybe users of these SI/CIK cards should write a module.

I have tested that this pull request works with modern amdgpu cards.
