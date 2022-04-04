From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure that `torchvision` uses the same `cudatoolkit` version as `pytorch`
Date: Mon, 04 Apr 2022 17:35:04 +0000
Message-ID: <166948.c1087829066@nixpkgs.nixlore.dev>
In-Reply-To: <166948@nixpkgs.nixlore.dev>
References: <166948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166948#issuecomment-1087829066
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doing this now in https://github.com/NixOS/nixpkgs/pull/167016 however we're missing cudaArchList.

Parameterizing the new `cudaPackages ` with `cudaArchList` is an interesting option! One question to answer is whether we want to (keep) allow(ing) to mix packages built with different cuda capabilities. Scenario: a user pulls an all-capabilities package from cache but then builds an unsupported package and wants to save time building just for their own hardware
