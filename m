From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Sat, 12 Sep 2020 03:21:23 +0000
Message-ID: <95880.c691394994@nixpkgs.nixlore.dev>
In-Reply-To: <95880@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#issuecomment-691394994
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just posted [another comment](https://github.com/NixOS/rfcs/pull/42#issuecomment-691392134) about backwards compatibility in the RFC (saying it's up to the module writer to decide how to handle backwards compatibility). I guess the [original comment](https://github.com/NixOS/rfcs/pull/42#issuecomment-475873999) by me that @aanderse linked is still relevant, but I think I mostly wrote that in relation to *new* NixOS modules. So if you create a new module, it should definitely not have an `extraConfig` if it can instead be `settings`. The RFC was mainly just intended for new modules because I knew backwards compatibility could be a problem.

While I'd love for all existing modules to eventually adapt the `settings` approach, I think backwards compatibility is still important, and for popular modules like postgresql it might make sense to keep supporting `extraConfig` for a while before deprecating it, even though `settings` won't have its full potential during that time. Maybe one release of it being supported with a deprecation warning would be nice.
