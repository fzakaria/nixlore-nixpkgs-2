From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Tue, 19 Jan 2021 05:20:40 +0000
Message-ID: <100833.c762608060@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-762608060
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The original argument was to say that the output of `builtins.parseDrvName` should match the `pname` and `version` attributes.

That function is terrible by design and cannot really be fixed (compare `darcs-to-git-2015-06-04` and `twmn-git-2018-10-01`) so I would argue that it should be deprecated. Instead, we should use [`lib.getName`](https://github.com/NixOS/nixpkgs/blob/3b2ef0493a234ad880cc8b38483b233c0869d249/lib/strings.nix#L520) and [`lib.getVersion`](https://github.com/NixOS/nixpkgs/blob/3b2ef0493a234ad880cc8b38483b233c0869d249/lib/strings.nix#L537), which are aware of `pname` and `version` attributes.

I have also made a [PR with similar change against `nix-env -q`](https://github.com/NixOS/nix/pull/4463) so that Repology can work.
