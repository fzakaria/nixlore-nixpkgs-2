From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make cudatoolkit 11.x and cudnn 8.x the default major versions [WIP]
Date: Mon, 21 Mar 2022 23:48:22 +0000
Message-ID: <164820.c1074532186@nixpkgs.nixlore.dev>
In-Reply-To: <164820@nixpkgs.nixlore.dev>
References: <164820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164820#issuecomment-1074532186
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I think I finally understand now. It looks to me like probably the valid combinations (for pytorch) are 
* cudnn 7.x + cuda 10.x, or 
* cudnn 8.x + cuda 11.x 

It seems pretty clear now looking at 

* https://github.com/pytorch/pytorch/blob/v1.11.0/.circleci/docker/build.sh#L84-L262 and
* https://github.com/pytorch/pytorch/blob/v1.11.0/.circleci/cimodel/data/pytorch_build_definitions.py#L62

So a default bump to cudnn 8 would need to be paired with a default bump to cuda 11. Is that something we want to do? Or should I look at [cudnn 7.6 with cudatoolkit 10.2](https://github.com/NixOS/nixpkgs/compare/master...rehno-lindeque:cudnn-7.6-cudatoolkit-10.2) instead?
