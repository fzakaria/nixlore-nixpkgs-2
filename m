From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudatoolkit: reintroduce version 11.7.0 to master
Date: Wed, 10 Aug 2022 02:25:30 +0000
Message-ID: <185557.r1067570078@nixpkgs.nixlore.dev>
In-Reply-To: <185557@nixpkgs.nixlore.dev>
References: <185557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185557#pullrequestreview-1067570078
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for resubmitting this @dguibert and apologies that this has been more involved than expected!

I think these changes look good, but I'd actually like us to go a bit further and de-couple TensorRT and cudatoolkit evaluation! It's totally fine for an upgrade to one of the packages to end up marking other derivations as broken, but breaking evaluation is a huge problem. Having to constantly keep the two in sync is an unnecessary burden on both packages and really came back to bite us in https://github.com/NixOS/nixpkgs/pull/179912. 

Could we refactor `pkgs/development/libraries/science/math/tensorrt/extension.nix` a bit such that upgrading cudatoolkit can be done without breaking the evaluation of tensorrt?
