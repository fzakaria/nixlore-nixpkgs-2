From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 00:11:39 +0000
Message-ID: <167016.c1086981763@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1086981763
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU right now only a single version of cudnn is supported per cudaPackages set. In order to workaround this, I'd suggest simply including every cudnn version in every cudaPackages set. The `cudnn` derivation should be smart enough to mark itself as broken when used in conjunction with an incompatible `cudatoolkit` version. That way users can also override if they would like to use a combo that is not officially supported.
