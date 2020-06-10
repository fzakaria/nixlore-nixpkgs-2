From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: make sure all config options have the same value
Date: Wed, 10 Jun 2020 17:28:21 +0000
Message-ID: <90065.c642152046@nixpkgs.nixlore.dev>
In-Reply-To: <90065@nixpkgs.nixlore.dev>
References: <90065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90065#issuecomment-642152046
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a use case where a feature is explicitly disabled somewhere, enabled somewhere else and yet you want the result to be that the feature gets enabled?

This is exactly what we *don't* want to happen in the use case I mentioned before (when someone wants to disable a feature for security reasons).

IMO it's better for the build to break if there are conflicting definitions inside `nixpkgs` so that the issue can be investigated and the appropriate result can be selected on a case-by-case basis using priorities, since in some cases we may want the result to be enabled and in other cases to be disabled.

IMO the current merge strategy of silently choosing one value when there are conflicting definitions is extremely unintuitive, has led to undesired configurations for quite a long time (in hardened kernels and also for user configs, although I understand the latter will be fixed with mkDefault) and will very likely lead to the same problem in the future.

I agree that using `mkDefault` in nixpkgs is better so that user configurations take priority by default.
