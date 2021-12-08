From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSourcehut: allow recursive fetching
Date: Wed, 08 Dec 2021 04:53:14 +0000
Message-ID: <148606.rc764547580@nixpkgs.nixlore.dev>
In-Reply-To: <148606.rc762495043@nixpkgs.nixlore.dev>
References: <148606@nixpkgs.nixlore.dev> <148606.rc762495043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148606#discussion_r764547580
X-GitHub-Login: McSinyx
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

IMHO people should be consulting the documentation instead of guessing which parameter a function would take.  If such reasoning does not change you mind and no one else has an opinion on this, I'm fine with renaming it to `fetchSubmodules` though.
