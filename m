From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Introduce `types.raw` and `types.unconditional`
Date: Thu, 17 Feb 2022 17:13:06 +0000
Message-ID: <132448.c1043202608@nixpkgs.nixlore.dev>
In-Reply-To: <132448@nixpkgs.nixlore.dev>
References: <132448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448#issuecomment-1043202608
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a bit too convoluted with too many separate changes. I split off the `emptyValue` fixes into https://github.com/NixOS/nixpkgs/pull/160487

I also thought about it some more: Making options default to the `emptyValue` of their `type` is a bit weird and might break some assumptions. Specifically currently there's the assumption that users get an error when a type is not set but it's used, which would kind of not be a thing anymore for values with such a default. So I'm not doing that in the above PR
