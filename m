From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Thu, 06 May 2021 10:52:25 +0000
Message-ID: <119731.rc627313402@nixpkgs.nixlore.dev>
In-Reply-To: <119731.rc617498725@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.rc617498725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r627313402
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -134,7 +134,33 @@ Attribute Set `lib.platforms` defines [various common lists](https://github.com/
> [...]
> +
> +Tests that are part of the source package are often executed in the `installCheckPhase`.
> +
> +Prefer `passthru.tests` for tests that are introduced in nixpkgs because:
> +
> +* `passthru.tests` tests the 'real' package, independently from the environment in which it was built
> +* we can run `passthru.tests` independently
> +* `installCheckPhase` adds overhead to each build

(I agree that that is not great, but I don't think it is important enough to list it as a reason to prefer `passthru.tests` here)
