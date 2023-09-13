From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-2: don't write to /dev/kmsg if booting in container
Date: Wed, 13 Sep 2023 05:27:33 +0000
Message-ID: <254416.c1716970812@nixpkgs.nixlore.dev>
In-Reply-To: <254416@nixpkgs.nixlore.dev>
References: <254416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254416#issuecomment-1716970812
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This script already has conditional checks for if running in a container. Would it not be better to use something like `if [ ! -z "$container" ]; then` ? It may be worth doing some testing using [containers](https://search.nixos.org/options?show=containers&from=0&size=50&sort=relevance&type=packages&query=container), assuming that they are part of the reason these conditionals exist.

Good point, it's worth checking if `/dev/kmsg` is absent in various container runtimes, most likely it is, I will take a look. 

> 
> You'll also want to get reviews from a wider audience, probably from people who have worked on these init stage scripts in the past.

:+1:
