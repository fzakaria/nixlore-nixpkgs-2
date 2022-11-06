From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use acme locations only on port 80
Date: Sun, 06 Nov 2022 12:00:05 +0000
Message-ID: <199033.c1304784282@nixpkgs.nixlore.dev>
In-Reply-To: <199033@nixpkgs.nixlore.dev>
References: <199033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199033#issuecomment-1304784282
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to wrap this up instead of leaving the PR dangling. There's a balance that has to be reached between complexity in the Nix module and in the target application config. This has been prevalent in the ACME module for quite some time, where we keep adding complexity to handle edge cases that otherwise can't be fixed, and the module continues to get harder to maintain.

In the case of this PR, having acmeLocation in the Nginx config unconditionally does not break anything. For the sake of maintainability, I'd rather not add these extra conditionals to the module. There's no issue being fixed here other than simplifying the configuration, which I don't think is a strong enough motive for a merge here.

If we're in agreement, I want to close this PR. I do appreciate you taking the time to make the PR, but I don't think it's something we should change.
