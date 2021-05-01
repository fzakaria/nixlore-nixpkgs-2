From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 01 May 2021 10:55:57 +0000
Message-ID: <120440.c830612490@nixpkgs.nixlore.dev>
In-Reply-To: <120440@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#issuecomment-830612490
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, are the old versions of `radicale` still supported upstream?
> 
> No, they are not. But using a newer version requires changes to the configuration (and the data format is different between version 1 and the others), so we keep them for old `system.stateVersion`s. I don't know of any vulnerabilities in the old versions.
> If we want to get rid of this behaviour, we could require that people set their own package unless the `system.stateVersion` is new enough.

I suggest the following: We remove the old package versions from Nixpkgs since keeping them gives a sense of them still being supported. In the NixOS service, we add an assertion that checks whether `package` is set by hand in case `system.stateVersion` is not recent enough.
