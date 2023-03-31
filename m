From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lmms: Add support for Carla
Date: Fri, 31 Mar 2023 11:56:42 +0000
Message-ID: <223103.c1491816471@nixpkgs.nixlore.dev>
In-Reply-To: <223103@nixpkgs.nixlore.dev>
References: <223103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223103#issuecomment-1491816471
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the upstream issue: [LMMS/lmms#6395](https://github.com/LMMS/lmms/issues/6395) And here is the corresponding patch: [LMMS/lmms#6403](https://github.com/LMMS/lmms/pull/6403) Could you apply it with `fetchfatch`? (https://github.com/LMMS/lmms/commit/3518d307f47c79db06bd0e9430f39b91488673dc.patch) Fixes with `sed` are difficult to maintain, it is hard to know when they become obsolete.

@orivej It looks like the files plugins/carlabase/carla.h were renamed to camelcase at some point so the patch doesn't apply. 

Even if we change the names it still doesn't apply because of this [line](https://github.com/PhysSong/lmms/blob/9c49a7747c38ac0a3dd1c21d30019a830155d500/plugins/CarlaBase/Carla.h#L3) (and others) which comes from [this](https://github.com/LMMS/lmms/pull/5846) feature

[This](https://github.com/archlinux/svntogit-community/blob/packages/lmms/trunk/lmms-carla-export.patch) patch from Arch Linux  would apply or we could also include it ourselves.
How do you suggest to proceed?
