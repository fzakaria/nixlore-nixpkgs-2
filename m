From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: Respect nixpkgs Python package overrides instead of replacing them
Date: Wed, 16 Jun 2021 08:06:11 +0000
Message-ID: <104161.c862147415@nixpkgs.nixlore.dev>
In-Reply-To: <104161@nixpkgs.nixlore.dev>
References: <104161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104161#issuecomment-862147415
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand the problem, but not the solution.

If you override `packageOverrides` twice, its value from the second overriding, i.e. the one in `pkgs/servers/home-assistant/default.nix` is used. If we also want to respect existing `packageOverrides` from overlays, we need to add existing ones to the list of `packageOverrides` we pass to `override`.
