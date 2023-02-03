From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package all supported versions
Date: Fri, 03 Feb 2023 10:37:22 +0000
Message-ID: <213943.c1415662482@nixpkgs.nixlore.dev>
In-Reply-To: <213943@nixpkgs.nixlore.dev>
References: <213943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213943#issuecomment-1415662482
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll chime in to say that I'm completely in favor of having all the supported k3s versions present in nixpkgs, which I believe is typically 3 versions.
This is something I've wanted for myself in the past as well quite a few times.

I don't think we should keep k3s releases in unstable if they're no longer supported by upstream (at that point, if someone wants them, they can use an older nixpkgs or grab em themselves), but for as long as kubernetes / rancher may be releasing new updates for the version, I think keeping it around will make sense.

We'll also want to backport to stable releases appropriate patch releases (any where the corresponding minor version is in that stable release).

I think the most complexity in this will be figuring out the best way to structure the package internally, for maintainability, and the best way to automate those changes to unstable.
