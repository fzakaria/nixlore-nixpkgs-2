From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: declarative creation of buckets/groups/policies/users (#89559)
Date: Wed, 31 May 2023 12:45:47 +0000
Message-ID: <164235.c1570167949@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235#issuecomment-1570167949
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The virtual host can not. The S3 bucket (currently) can. But that is exactly what I'm trying to change: I would like the buckets to be in an inmutable, declared state. Of course the _content_ should be mutable, but the bucket itself should not.

Right, so the idea is that some piece of state (the set of buckets that exist) is managed declaratively, while another part (the content of the buckets) is not. That by itself is not a problem, it's how all of NixOS works. What makes this tricky in this case is that the dynamic part of the state *depends on* the static part of the state.

We need to ask: What should NixOS, when applying a configuration, do if it finds a bucket that's not declared.
You essentially have two options here:
1. Leave the bucket alone. This is what the existing `ensure*` options in NixOS do, and it's the "safe" option. But it also means that the set of buckets is not fully managed declaratively. With this option, if you ever remove declaratively managed buckets, you will end up leaking them and having to manually remove them.
2. Delete the bucket. This would be more thorough and not leak buckets, but it bears the danger of losing data irrecoverably. In any case, it means that you can not fearlessly try out and roll back a NixOS configuration.

FWIW, I don't think that this is a blocker for this PR. As others have noted, `ensure`-style options are already a thing. Just wanted to clarify why this is a bit spicier than e.g. nginx virtualhosts.
