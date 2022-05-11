From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Wed, 11 May 2022 09:08:27 +0000
Message-ID: <172320.c1123402707@nixpkgs.nixlore.dev>
In-Reply-To: <172320@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#issuecomment-1123402707
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada - wordexp looks interesting. As for patterns like `${VAR:-VALUE}` and `${VAR:+VALUE}`, it would be nice if we had some replacement for these in the binary wrappers.
> 
> I think
> 
> ```shell
> --set X '${Y:-$Z}'
> ```
> 
> would be equivalent to this (assuming wordexp is able to expand '$Y' and '$Z' at runtime)
> 
> ```shell
> --set X '$Y'
> --set-default X '$Z'
> ```
> 
> Need to think a bit more about `${VAR:+VALUE}` though. It might make sense to introduce some new "primitive" to make something equivalent to this possible in binary wrappers. I'm also curious about the performance impact of using wordexp.

Huh... Actually re-reading wordexp documentation it really looks like what we want (it expand env vars too, I thought it only expanded things like `~`). So yeah, looks exactly what we want. Needs more testing though.

I also wouldn't worry too much about the performance. I think this would be better to be behind a flag anyway, since I think having it enabled by default (at least for now) can cause some issues.

@bergkvist Can you open an issue for this? I think it would be useful to concentrate the discussion there, instead of a closed PR.
