From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: default = {} for submodule not respected
Date: Tue, 09 Feb 2021 14:18:45 +0000
Message-ID: <112494.c775973144@nixpkgs.nixlore.dev>
In-Reply-To: <112494@nixpkgs.nixlore.dev>
References: <112494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112494#issuecomment-775973144
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably best solved by attacking the use case directly, by implementing "optional" options that do not appear in `config` when they're not set. This feature is also desirable for RFC42 options.

In your example specifically, the `foo` option should be optional with such a new feature.

I don't think we can change the module system such that a single setting always ends up in `config` unmodified. We have too many uses of value-altering types, including `submodule` and `coercedTo` which is useful for compatibility with out-of-tree modules (including user configurations). The `mkOption` `apply` parameter and - to some degree - value merging would not make much sense either if this was a goal.
So, I agree it should be documented that values change when they go through the module system.
