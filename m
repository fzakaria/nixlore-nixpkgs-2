From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Thu, 02 Feb 2023 13:48:26 +0000
Message-ID: <211231.c1413774267@nixpkgs.nixlore.dev>
In-Reply-To: <211231@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#issuecomment-1413774267
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#213914 looks simpler and is the more python-native approach using `packageOverrides` for the package set and `overridePythonAttrs` to propagate plugins into the poetry package. 

I think I prefer it also because it relies less on a bespoke wrapping logic, like is the case here.

The downside of the override approach is that you get to rebuild poetry, which takes a minute on my desktop due to five very slow tests. We could however also just disable tests on the overridden derivation to get that penalty out of the way.

(formed this opinion while discussing the situation with K900 in a private chat)
