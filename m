From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 23:11:39 +0000
Message-ID: <172320.c1122999616@nixpkgs.nixlore.dev>
In-Reply-To: <172320@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#issuecomment-1122999616
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada - wordexp looks interesting. As for patterns like `${VAR:-VALUE}` and `${VAR:+VALUE}`, it would be nice if we had some replacement for these in the binary wrappers.

I think
```sh
--set X '${Y:-$Z}'
```
would be equivalent to this (assuming wordexp is able to expand '$Y' and '$Z' at runtime)
```sh
--set X '$Y'
--set-default X '$Z'
```

Need to think a bit more about `${VAR:+VALUE}` though. It might make sense to introduce some new "primitive" to make something equivalent to this possible in binary wrappers. I'm also curious about the performance impact of using wordexp.
