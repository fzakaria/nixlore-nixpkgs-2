From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSourcehut: allow recursive fetching
Date: Tue, 07 Dec 2021 19:07:49 +0000
Message-ID: <148606.rc764286706@nixpkgs.nixlore.dev>
In-Reply-To: <148606.rc762495043@nixpkgs.nixlore.dev>
References: <148606@nixpkgs.nixlore.dev> <148606.rc762495043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148606#discussion_r764286706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -82,4 +82,11 @@ This is used with repo.or.cz repositories. The arguments expected are very simil
> [...]
> -This is used with sourcehut repositories. The arguments expected are very similar to fetchFromGitHub above. Don't forget the tilde (~) in front of the user name!
> +This is used with sourcehut repositories. Similar to `fetchFromGitHub` above,
> +it expects `owner`, `repo`, `rev` and `sha256`, but don't forget the tilde (~)
> +in front of the username! Expected arguments also include `vc` ("git" (default)
> +or "hg"), `domain` and `recursive`.
> +
> +If `recursive` is `true`, `fetchFromSourcehut` uses `fetchgit` or `fetchhg`
> +with `fetchSubmodules` or `fetchSubrepos` set to `true`, respectively.

but most people will use it to fetch git things and don't even know it supports hg. For example if projects move to sourcehut there will be confusion when the fetcher is changed and the question comes up why that isn't accepted, too.
