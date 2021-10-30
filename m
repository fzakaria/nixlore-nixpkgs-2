From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Expand list of supported platforms
Date: Sat, 30 Oct 2021 14:51:28 +0000
Message-ID: <143732.c955262429@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732#issuecomment-955262429
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is all this `,` and `+` anyways? I don't know any such syntax yet. We should only do thing we support in `parse.nix`, where the `system` is always two components, and the `config` might be more, and only the entire record is fully generally and *not* fully serializable as a `-`-separated string.

So yes I do agree with @r-burns. Either we pare this back to be just doubles, or we make it non-string full records, in which case it should be merged with `examples.nix`.

The underlying problem, as usual, is that Flakes are ignorant about how we've dealt with platforms in Nixpkgs in recent years.
