From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Tue, 29 Mar 2022 16:31:59 +0000
Message-ID: <166229.c1082101304@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1082101304
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Individually answering the questions.

> If we make sure that in the module we make for software, the cookie has to be defined, would that not solve our problem ? 

:+1: It does for the binaries meant to be used as long running services.

>  I'm not sure yet what is the problem with enforcing that the cookie is set in the nixos module.

I don't see any either for binaries meant to be used as long running services.

> To be sure, here is what I am advocating for
[https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/plausible.nix#L237](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/plausible.nix?rgh-link-date=2022-03-29T13%3A15%3A30Z#L237)
I noticed that you are adding a wrapper for the cookie directly in the package, I think it should be done in the module if possible.

:+1: 

>  if you want to run it from the cli. Are you saying that would be too inconvenient ? (just want to clarify).

Yes. This whole story started out by a confused user pinging me on IRC facing this exact error (not being able to run pleroma_ctl from the CLI), they were rightfully confused by the following error message:

```cat: /nix/store/5bl9vq8acxf7h6s0rdxwm08g6p32sqs8-pleroma-2.4.2/releases/COOKIE: No such file or directory```

My knowledge of Erlang and Elixir is **very** limited, I took this opportunity to dig a bit more into EVM.

I now realize this whole story boils down to the threat model you had in mind when writing this. Since I'm a novice here, I'm going to describe what I see as the current threat model. Could you confirm this is what you had in mind, just to make sure we're at the same page here?

From what I can tell, elixir uses the `RELEASE_DISTRIBUTION` value to determine whether `epmd` will be disabled, listening on localhost or listening for external connections. It defaults to `sname`, which, quoting the [doc here](https://hexdocs.pm/mix/1.10.4/Mix.Tasks.Release.html), "allows access only within the current system". As far as I can tell, there's currently no way to override this variable in the current Nixpkgs BEAM infra, meaning there's no way for a Erlang node living on another host to connect with the node. In conclusion, regardless where we store the cookie (in the store, in a protected folder), we won't be carelessly exposing the Erlang node on internet.

Now, let's consider the local users. If we were to store the release cookie in the Nix store, it would mean that **any** user having access to the machine running the Erlang node could get an interactive access to it provided they can find the world-readable cookie in the Nix store. This is the unacceptable part leading us not to store the running cookie to the store.

^ Is this threat model correct or am I (once again) missing something?

----------------------------------

In the end, I think this situation boils down to a single question: how common is it to find Elixir binaries meant to be both short-lived and used interactively [^1].

- If it's fairly common, we should find a clever way to setup a dummy cookie that could potentially live in the store provided the short-lived nature of the node using it.
- If it's uncommon, then it's probably more sensible to leave things are they are and manually patch `pleroma_ctl` in the end.

[^1]: ie. is `pleroma_ctl` a really weird and uncommon use case of elixir?
