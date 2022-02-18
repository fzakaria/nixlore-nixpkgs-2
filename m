From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: investigate using jdupes/fdupes to reduce package sizes
Date: Fri, 18 Feb 2022 19:09:45 +0000
Message-ID: <147329.c1045036678@nixpkgs.nixlore.dev>
In-Reply-To: <147329@nixpkgs.nixlore.dev>
References: <147329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147329#issuecomment-1045036678
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that all of the options that involve hard links are useless for us, as Nix’s NAR format doesn’t support hard links. This includes all of the instances of `jdupes -L` that have already been committed. We need to use `jdupes -l` instead (along with `-H` if the upstream install script has already created some hard links).

I have been usign `jdupes -L` (hard links) in some derivations for icons and themes, with a very good result. The reduction in disk allocation is better than with `jdupes -l` (symbolic links). Therefore I do not understand how exactly it is useless.

What does it mean when you say _Nix’s NAR format doesn’t support hard links_?
