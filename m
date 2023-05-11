From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] setuptools-scm: add setup hook for version and sources inclusion
Date: Thu, 11 May 2023 06:39:46 +0000
Message-ID: <229460.r1421844422@nixpkgs.nixlore.dev>
In-Reply-To: <229460@nixpkgs.nixlore.dev>
References: <229460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229460#pullrequestreview-1421844422
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to add something to detect and discourage manually set variables? 

Do you mean for projects that already set `SETUPTOOLS_SCM_PRETEND_VERSION`, to add a warning that tells them not to do that?

> Do we want to deprecate them? 

Deprecate what? 🤔 Variables? What variables?

> Do we want to detect git directories and do something if there is one?

I think this case won't happen very often. And Git is not the only player in town. I guess we can just have a good default like this new one, and let those that use these features add these new variables to disable these hooks.

OTOH, a squashed git source should basically contain no version data and should behave mostly the same when including files.
