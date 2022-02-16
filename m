From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: investigate using jdupes/fdupes to reduce package sizes
Date: Wed, 16 Feb 2022 07:32:34 +0000
Message-ID: <147329.c1041195818@nixpkgs.nixlore.dev>
In-Reply-To: <147329@nixpkgs.nixlore.dev>
References: <147329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147329#issuecomment-1041195818
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that all of the options that involve hard links are useless for us, as Nix’s NAR format doesn’t support hard links. This includes all of the instances of `jdupes -L` that have already been committed. We need to use `jdupes -l` instead (along with `-H` if the upstream install script has already created some hard links).
