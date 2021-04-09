From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: use override before overridePythonAttrs
Date: Fri, 09 Apr 2021 22:45:02 +0000
Message-ID: <118719.c817011520@nixpkgs.nixlore.dev>
In-Reply-To: <118719@nixpkgs.nixlore.dev>
References: <118719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118719#issuecomment-817011520
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt 
Commit f9bd8b1 broke home assistant, when no overrides where used.
When I applied `overridePythonAttrs` it was also broken.
As I understand it, the problem is, that one can't call `override` on the result of the `overridePythonAttrs` invocation.
The problem with your override then seems to be similar, only that it's `overridePythonAttrs` which is not available, after calling `overrideAttrs`.
Going back to the original solution really seems best.
