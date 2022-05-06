From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Fri, 06 May 2022 19:13:26 +0000
Message-ID: <166229.c1119937747@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1119937747
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I haven't commented on this so far.

The fact that `mix release` generates a cookie file during the release step is really not great. It also means that many other distros and official installation guide have users end up with a well-known default cookie.
This problem is not NixOS-specific. This is something that should be fixed long-term in upstream.

I think it's fine if we put a well-known default cookie in the Nix store, because that is how the `mix release` process works for now.

Instead, I think the proper solution here is to completely disable the distribution features of the beam VM by default in all the NixOS modules. This can be done by setting `RELEASE_DISTRIBUTION=none` (at runtime) and prevents the beam process from binding to an additional port for distribution features, and also starting epmd.
It will still require a cookie to run, but it could use the default cookie from the nix store since it is not really used for anything.

If someone wants to set up an installation with distribution features and do that _securely_, it's their task to properly secure access to those ports and set a different cookie.
