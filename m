From: "sleiner" <sleiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Thu, 23 Feb 2023 18:54:02 +0000
Message-ID: <217768.c1442273128@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1442273128
X-GitHub-Login: sleiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `HELM_PLUGINS` set to the path set up by nix when `helmfile` is called fixes the issue, yes 👍🏻
And the snippet that you posted works and does that automatically - which is great, thanks @06kellyjac! :-)

Still, this does not seem like a proper fix to me... My expectation as a user of what _should_ be happening is: nix's helmfile should "just work" with nix's helm plugins, just as helm itself does. As a user, I do not have to take extra steps to get this to work.

A possible approach I can think of (without having any nix developer experience and only using it for a few hours):
- Wrap the `helmfile` command, just as the `helm` command is wrapped.
- In the wrapper, set `HELM_PLUGINS`.
- In order to not make this a weird one-off coupling between helmfile and helm and require the helm package to expose the plugins directory somehow, the wrapper could use the output of `helm env` to have both the `helmfile` and `helm` share the same environment information, regardless of whether it is the plugins directory or anything else that the helm wrapper might add.

What do you think, @06kellyjac? What do the maintainers think?
