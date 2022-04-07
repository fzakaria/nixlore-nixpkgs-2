From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Thu, 07 Apr 2022 15:30:35 +0000
Message-ID: <161977.c1091882224@nixpkgs.nixlore.dev>
In-Reply-To: <161977@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#issuecomment-1091882224
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's my expression for `coq-dev`:

You should not override the derivation directly, the selection of the proper configuration at use is made "earlier". You should use `coq.override` instead, as in:
```
coq_HEAD = self.coq.override {version = ~/src/coq;}
```
