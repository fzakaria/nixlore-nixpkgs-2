From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Thu, 15 Apr 2021 21:07:10 +0000
Message-ID: <119452.c820730729@nixpkgs.nixlore.dev>
In-Reply-To: <119452@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#issuecomment-820730729
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @happysalada, thanks for taking the time to look at this. I wasn't aware of the erlang-ls derivation you linked but I am aware of [this one](https://github.com/id3as/nixpkgs-nixerl/blob/fdafbbaf777e8bd80e985166714d2910b68d6583/erlang-ls/erlang-ls-0.13.0.nix), which works very well. The problem with both of these is that they use something like [fetchRebar3Deps](https://github.com/NixOS/nixpkgs/blob/544664d484f7d29fcd02957e5cd6cbe978208b80/pkgs/development/beam-modules/fetch-rebar-deps.nix), which relies on giving `rebar3` internet access in a fixed output derivation. There are some issues with this approach which are discussed [here](https://github.com/NixOS/nix/issues/2270). I have two main concerns, the first is around reproducibility - although `rebar3` does lock dependencies, it doesn't lock plugins, so an update to a plugin could stop a derivation from building in the future. The second is around auditability and the ability to track exactly where dependencies are coming from (and cache/mirror them). So my aim with this PR would be not to replace `rebar3Relx` but rather `fetchRebar3Deps`.

Thanks for the offer of being part of the beam maintainers list, I will have to read more about what this involves :). It is a shame to hear that I'm the only active erlang user! I think part of the problem might be that erlang is generally used to build bespoke (web) applications rather than packages that people would want to see packaged in `nixpkgs`, so I think it would be good to focus on improving the experience of developing and deploying such applications using `nix`.
