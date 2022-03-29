From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Tue, 29 Mar 2022 13:15:30 +0000
Message-ID: <166229.c1081857926@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1081857926
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, thanks for starting this!

let me try to summarize the problem.
When we build a mix release, a cookie is created. In nix we remove that cookie in the build script. The fear being that by default all release run in epmd mode and so one person with the cookie for a particular elixir software in nix could connect to all the other nix instances of that software if the person forgot to replace that cookie.
The problem at present is that with elixir 1.13, a release will just refuse to start if not provided a cookie. Since we remove the default one, if the user packaging software for nix doesn't provide an option to replace the cookie,, then the software won't start at all.

I have a couple of questions.
If we make sure that in the module we make for software, the cookie has to be defined, would that not solve our problem ? Are you saying that each user packaging a software needs to make sure to add that cookie option to the module they create and that it makes it harder ? I'm not sure yet what is the problem with enforcing that the cookie is set in the nixos module.
To be sure, here is what I am advocating for
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/plausible.nix#L237
I noticed that you are adding a wrapper for the cookie directly in the package, I think it should be done in the module if possible.
I understand that the problem with that approach is for other binaries than the service. for example, for your pleroma_ctl you would have to do something like
`RELEASE_COOKIE=$(cat cookie_path) "${pleroma}"/bin/pleroma_ctl create` if you want to run it from the cli. Are you saying that would be too inconvenient ? (just want to clarify).
