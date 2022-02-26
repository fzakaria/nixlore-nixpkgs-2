From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Sat, 26 Feb 2022 13:44:11 +0000
Message-ID: <119049.c1052128933@nixpkgs.nixlore.dev>
In-Reply-To: <119049@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#issuecomment-1052128933
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question: Both elixir tuples and lists are encoded using nix lists. Could we let the program that reads the configuration figure out which one of these it expects automatically and use that? Similarly, for elixir maps and keyword lists, which are both encoded using nix maps.
> 
> Would it be possible to serialize to JSON, but then generate an elixir config which just serializes the JSON to the appropriate structure?

Do you mean having a configuration reader built in Elixir that de-serialize into the proper structure, i.e. choosing between tuple or list and map or keyword list?

I'm not sure this is feasible, to my knowledge there isn't a proper schema for configuration to define in Elixir projects. I could create an Elixir project that does something if a particular configuration key is a tuple, and something else if that configuration is a list.
