From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faiss: 1.7.2 -> 1.7.4
Date: Fri, 28 Apr 2023 08:56:38 +0000
Message-ID: <224083.c1527218539@nixpkgs.nixlore.dev>
In-Reply-To: <224083@nixpkgs.nixlore.dev>
References: <224083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224083#issuecomment-1527218539
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the passthru tests. I'll push with `format = "other";` and see the new logs

EDIT:

The error is:

```
FAILED test_local_search_quantizer.py::TestComponents::test_update_codebooks_with_double - AssertionError: 6374.6978 not less than 6140.4946
```

I'm getting the same error locally when I run `nix build --file ./. faiss.tests.pytest`. Upstream suggests that this error is harmless, so maybe I'll just disable the test
