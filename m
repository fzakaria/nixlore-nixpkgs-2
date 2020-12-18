From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: Respect nixpkgs Python package overrides instead of replacing them
Date: Fri, 18 Dec 2020 12:57:31 +0000
Message-ID: <104161.c748070571@nixpkgs.nixlore.dev>
In-Reply-To: <104161@nixpkgs.nixlore.dev>
References: <104161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104161#issuecomment-748070571
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Without this patch, any Python package overrides specified in a nixpkgs overlay won't make it into the `python3` that HA uses, only those overrides explicitly provided to HA via its `packageOverrides` argument will.

e.g. overrides specified as per below won't be available to HA currently, but will with this patch:
```nix
{ ... }:
{
  nixpkgs.overlays = [
    (self: super: {
      python3 = super.python3.override { packageOverrides = ...; };
    })
  ];
}
```
