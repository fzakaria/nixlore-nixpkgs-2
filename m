From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogun: remove non-distributable SVMlight code
Date: Fri, 17 Sep 2021 18:05:31 +0000
Message-ID: <136526.c921983962@nixpkgs.nixlore.dev>
In-Reply-To: <136526@nixpkgs.nixlore.dev>
References: <136526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136526#issuecomment-921983962
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Shogun is using non-distributable SVMLight code that should be removed from the package.
> > SVMLight uses a [non-standard license](https://github.com/shogun-toolbox/shogun/blob/shogun_6.1.4/doc/license/LICENSE_SVMlight.md) that doesn't allow distribution without the author's permission:
> 
> Seems like it would also be a good idea to set `meta.license = if withSvmLight then licenses.unfree else licenses.gpl3` so that it isn't redistributed by hydra.

That's a good catch, I didn't think about it.

Fixed on latest force-push.
