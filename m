From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime-merge cannot push to remote
Date: Sun, 24 May 2020 00:30:05 +0000
Message-ID: <88600.c633158972@nixpkgs.nixlore.dev>
In-Reply-To: <88600@nixpkgs.nixlore.dev>
References: <88600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88600#issuecomment-633158972
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after discussing this with the helpful folks on the Sublime Merge repository, I was able to figure out what the problem is, it is happening because the `ssh-askpass-sublime` functionality for `sublime_merge` actually depends on passing a special value as the `argv[0]` to the `sublime_merge` executable. However the `sublime_merge` file that `ssh-askpass-sublime` is trying to pass the `argv[0]` to is actually a wrapper script that calls `exec` to run the actual binary after setting up the proper environment variables. There doesn't appear to be any way for the bash script to detect the argv[0] that was passed to bash as $0 is overwritten with the path to the bash script. I'm not sure how we will resolve this issue but at least we know what is causing it now. Maybe we can create a wrapper for the `ssh-askpass-sublime` script that helps it execute the call properly against the un-wrapped binary or something.
