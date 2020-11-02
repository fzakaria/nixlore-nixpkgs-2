From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.geary: The name org.freedesktop.secrets was not provided by any .service files
Date: Mon, 02 Nov 2020 21:56:03 +0000
Message-ID: <102487.c720746676@nixpkgs.nixlore.dev>
In-Reply-To: <102487@nixpkgs.nixlore.dev>
References: <102487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102487#issuecomment-720746676
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you need a secrets daemon alongside geary because geary doesn't store credentials on its own

Makes sense.

> What exactly would be the expected behavior in your opinion?

That is an excellent question ;).

*ideally* I think `nix-shell -p geary` would come with a 'default secrets daemon' that is started when I start geary and don't have a secrets manager of my own. That's probably prohibitively hard to do, though, since you wouldn't want to pull in that secrets manager when you already have one running, so that is tricky.

As a second choice, a better error message saying "Hey, you don't seem to have a secrets daemon running, please start one! gnome-keyring is a reasonable choice" instead of the current stack dump. I guess that's an upstream issue.

It would be great if we could also find a way to tell people about `programs.geary.enable`, but I'm not sure what would be a reasonable place to put that.

I guess I should close this issue as it's not a nixpkgs problem (though it does lead to a disappointing experience, so if we *can* come up with something more to do here feel free to reopen ;) ).
