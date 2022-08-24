From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.23.1 -> 0.28.1
Date: Wed, 24 Aug 2022 18:46:15 +0000
Message-ID: <170534.c1226103127@nixpkgs.nixlore.dev>
In-Reply-To: <170534@nixpkgs.nixlore.dev>
References: <170534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170534#issuecomment-1226103127
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @happysalada, I think I misunderstood your question regarding the failing tests (thought you mean the `doCheck`, not the `passthru.tests` :see_no_evil: )

Yes, I think you are right with your assumption of an API Change breaking the test.

The error mentioned is raised by an [assertion, checking whether the creation of an index in a new setup meilisearch instance was successful](https://github.com/NixOS/nixpkgs/blob/0b4b412714e798056424b5e01e04a8bf462a9859/nixos/tests/meilisearch.nix#L41):

```
assert len(indexes) == 1, "index wasn't created"
```

However, the endpoint in use (`/indexes`) returns the following (with the index already created):
```
{'results': [{'uid': 'movies', 'createdAt': '2022-08-24T18:08:52.727732992Z', 'updatedAt': '2022-08-24T18:08:52.727732992Z', 'primaryKey': None}], 'offset': 0, 'limit': 20, 'total': 1}
```

Therefore, the assumption's `len(index)` returns `4`, causing the error.

---

The simplest fix would be to us the JSON's `total` attribute, representing the count of indexes.
I will open a PR right away.
