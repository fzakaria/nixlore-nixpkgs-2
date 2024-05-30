From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC42-style options that default to unset, to have no attribute in `config` despite option
Date: Thu, 30 May 2024 17:02:28 +0000
Message-ID: <158594.c2140281528@nixpkgs.nixlore.dev>
In-Reply-To: <158594@nixpkgs.nixlore.dev>
References: <158594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158594#issuecomment-2140281528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel like this should be part of `submodule` anymore, because it already bears so much complexity. Also RFC 42 settings are a use case where we're not doing any programming, but rather just modeling some data, so all the fixed point and introspection business is unnecessary.
Something simpler like `types.record` in https://github.com/NixOS/nixpkgs/pull/257511 could do the job instead, and it'd also be much easier and less risky to implement this feature onto that.
(Ignore `types.fix`; it's not capable enough to recover full submodule functionality, but we don't need that, and the module that contains the settings can be responsible for tying the knot. We don't need that to happen inside the settings itself; as said, we're not doing module-like programming in there.)
(A very concrete risk is that optionality implies having a `filterAttrs` somewhere, which adds strictness, as the attrNames of that requires evaluating all those declarations first, which IIRC currently isn't the case. Any new strictness will lead to unexpected errors including infinite recursions.)
I'm not sure exactly where to start with improving `types.record`, but I'll leave some comments. (Or maybe it's best to start from scratch?)

cc @infinisil
