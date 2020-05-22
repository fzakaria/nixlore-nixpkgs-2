From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime-merge cannot push to remote
Date: Fri, 22 May 2020 15:31:30 +0000
Message-ID: <88600.c632755607@nixpkgs.nixlore.dev>
In-Reply-To: <88600@nixpkgs.nixlore.dev>
References: <88600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88600#issuecomment-632755607
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Derpford,

Thanks for letting me know, I've never tried entering a SSH passphrase directly through Sublime Merge before so I've never run into this issue, my ssh-agent just always handles it.

I can say that the `ssh-askpass-sublime` binary IS being included by the nix package and that the `sublime_merge` executable is finding and executing it properly (I confirmed this with strace), however for whatever reason the `ssh-askpass-sublime` executable is just not creating the popup to ask for the passphrase and I don't understand why. I've followed up with the Sublime Merge team in [the issue you created on their Github](https://github.com/sublimehq/sublime_merge/issues/742), hopefully they will get back to me with some context about what the `ssh-askpass-sublime` executable is looking for so that we can update the package to provide that.
