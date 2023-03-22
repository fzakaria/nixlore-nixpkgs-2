From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 03:30:56 +0000
Message-ID: <222376.c1478873529@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478873529
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This wouldn't actually change anything, they'd still need to use mkProvider so they can be in the `terraform-provider` namespace.
> 
> Offering to maintain it is appreciated but doesn't change that _I'd_ still have to maintain it regardless as couldn't make changes to one and not the other.

That's actually an extremely good point. So there'd be no benefits from splitting them out into different folders. I feel like I need to brainstorm on this some more. The burden of maintaining workarounds is largely due to conditional logic in the update script, right? What if we could somehow keep all the conditional logic for github packages separate and keep the existing logic intact, perhaps with some sort of wrapper that called common functions but overrode the few things that are special to github repo packages?
