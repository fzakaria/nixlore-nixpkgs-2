From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Sat, 15 May 2021 16:10:47 +0000
Message-ID: <122374.c841685876@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-841685876
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry I'm quite late to the party, but if I understood correctly, this PR is the backbone for, in a future having a framework which will use nix to handle the compilation of the dependencies, is that correct? That would allow having a build cache for each dependency, track dependencies using Nix (i.e. not having hidden dependencies through fixed output derivations). This has some awesome properties, but I think there's a catch with the Elixir ecosystem, it's that there's a potential additional build input when compiling Elixir projects the usual way: the Application environment / configuration system. Elixir code can do basically anything at build-time, and some dependencies will produce different build outputs when given a different configuration. This is officially discouraged, but it can still happen in the wild.

For example:

```elixir
defmodule MyBadLib do
  @bad_attribute Application.get_env(:my_app, :my_config_key)
  @other_bad_attribute System.get_env("ENV_VARIABLE")

  def bad_func do
    @bad_attribute
  end

  def other_bad_func do
    @other_bad_attribute
  end
end
```

I don't think this is a blocker, since nixpkgs has a history of dealing with quirks like these, and if all else fails we have an alternative way of building mix projects. I'm just saying these kind of issues may be hard to detect and debug, and BEAM maintainers also need to be knowledgeable with these two different frameworks. This might also confuse newcomers.
