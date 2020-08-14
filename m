From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Fri, 14 Aug 2020 12:50:53 +0000
Message-ID: <89572.c674058664@nixpkgs.nixlore.dev>
In-Reply-To: <89572@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#issuecomment-674058664
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, I thought myself `traceSeq` was some variant of `showVal` (now deprecated) but it's actually different in usage.
The correct way is to do
```
else throw (traceSeq v "services.unbound.settings: unexpected type");
```
which shows something like
```
trace: <unexpected-value-here>
error: services.unbound.settings: unexpected type
```
