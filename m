From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 26 Feb 2021 08:25:31 +0000
Message-ID: <112477.c786490964@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-786490964
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson @DianaOlympos this is slowly starting to make sense to me.
Here is what I am thinking so far.
- The build step is just doing `mix compile`. (I'm thinking that there should be the ability to pass compile time flags probably. I know I almost always use the `--warnings-as-errors`
- The install step would be doing the `mix release`. Not sure about this one. Just thinking that those two steps need to be separated in order to enable passing frontend dependencies.
- I'm still not sure about having the buildMix also fetch the dependencies. Perhaps this should be separated and left to the user? The user would then fetch-mix-deps and then pass that to buildMix ?
