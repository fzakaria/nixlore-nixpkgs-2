From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin should not pull in Ruby, Python and Java unconditionally
Date: Sat, 22 Apr 2023 17:50:30 +0000
Message-ID: <227366.c1518716206@nixpkgs.nixlore.dev>
In-Reply-To: <227366@nixpkgs.nixlore.dev>
References: <227366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227366#issuecomment-1518716206
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As long as the out-of-the-box experience is good (no broken plugins by default)
> 
> What do you mean by this? Munin expects plugins to be explicitly installed in `/etc/munin/plugins.d`. For each of the plugins, it is the admins responsibility to check their requirements and ensure they are installed (except for the runtime, often they require certain tools or perl packages to be around).

Last time I used munin on NixOS, it'd auto-configure/auto-enable a bunch of plugins. If those auto-detected plugins require perl or java etc., and we *remove* those runtime deps by default, we might break setups that rely on defaults.

Maybe the `./nixos/tests/munin.nix` catches that?
