From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: use override before overridePythonAttrs
Date: Wed, 07 Apr 2021 10:44:22 +0000
Message-ID: <118719.c814809308@nixpkgs.nixlore.dev>
In-Reply-To: <118719@nixpkgs.nixlore.dev>
References: <118719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118719#issuecomment-814809308
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 
This fixes the problem.

What I still find a bit problematic, is the case, where the user wants to override the package herself and not only passes the package to the hass module but also to `environment.systemPackages` for example.
In this case the tests are executed and the user can't prevent it by using `overridePythonAttrs` themselves because of the problem of the invocation order.
So the user has to know, that they have to use `overrideAttrs` with `doInstallCheck = false` instead of `overridePythonAttrs` with `doCheck = false`.
