From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 12 Feb 2021 13:40:22 +0000
Message-ID: <112477.c778201293@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-778201293
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unless I misunderstand something, this is using mix releases to pack your application.

oops, that's my bad, I forgot to read *after* the comma. I got the impression that it wasn't when I read that there was no install phase, I figured that it was up to the end-user to choose what to install. In retrospect, that is obviously not the case.

> ask user to `mix release.init` and add the `RELEASE_TMP="/private/tmp"`

Isn't `mix release.init` for upstream to do? I am not sure what the `RELEASE_TMP` variable would mean, can you give more details?

I've had a bit of thinking and experimenting with your PR. First of all, I managed to compile the Elixir part of Mobilizon without any particular issues :tada: 

I was thinking that it would be best if we could specify in the configuration that we want these variables to be resolved at runtime, and fetch them from the environment (instead of fetching the environment at build time). I found this nice feature while looking through the docs: you can specify a [`runtime.exs` file](https://hexdocs.pm/mix/Mix.Tasks.Release.html#module-runtime-configuration), which is exactly what I wanted.

With this, I added my custom [Mobilizon `runtime.exs`](https://gist.github.com/minijackson/56742786ea5fd262d438e68e9d752108) in `preBuild`:

```nix
{
  # ...
  preBuild = ''
    cp "${./runtime.exs}" config/runtime.exs
  '';
}
```

With this, here's what I'm proposing for the moment: we add a `runtimeConfiguration` argument to `buildMix` which "environmentalizes" the configuration, and we automatically put in `$src/config/runtime.exs` and `mix release` takes care of the rest. This allows not recompiling the whole application on each configuration change, and would prevent secrets from being world readable in the Erlang bytecode stored in the Nix store.

An even better solution in my opinion would be to generate the `runtime.exs` in the style of RFC42, instead of going through environment variables. This would be nicer since there can be quite a lot of configuration options, so providing a `runtime.exs` which allows the modification of every variable can become quite tedious and error prone. The drawback for now is that we probably have to find a way to provide the `runtime.exs` outside of the release, which may be hacky. I'll try to find if this is possible.

But the good news is that I managed to get Mobilizon local instance up and running :tada:, although I had to compile the yarn part manually...
