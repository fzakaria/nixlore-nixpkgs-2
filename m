From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: default = {} for submodule not respected
Date: Fri, 13 Aug 2021 08:54:44 +0000
Message-ID: <112494.c898297845@nixpkgs.nixlore.dev>
In-Reply-To: <112494@nixpkgs.nixlore.dev>
References: <112494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112494#issuecomment-898297845
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a high-level explanation why we can't just pass default = {} and get {} out.

The `default` is a module, not the final value. Its "`options` and `config` values", which are none, are combined with the existing options, which have defaults, and those show up in the final value.

Other option types can transform their config values too.
