From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Attempt to source .profile if .xprofile not found
Date: Mon, 15 Aug 2022 19:20:11 +0000
Message-ID: <185987.c1215638753@nixpkgs.nixlore.dev>
In-Reply-To: <185987@nixpkgs.nixlore.dev>
References: <185987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185987#issuecomment-1215638753
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow sorry for blocking this! Yep you're right! I misread the docs. I thought it was mentioning that `~/.profile` wouldn't be loaded if `/etc/profile` existed. :woman_facepalming:

I'm still not sure if this is the "best approach" since `~/.profile` is bash-specific, but `xsessionWrapper` is already hard-coded to source `/etc/profile` which is also bash-specific. It looks like the `programs.bash.enable` option was deprecated for that reason: https://github.com/NixOS/nixpkgs/commit/90dac235bb409e5795aa460b34388c455178035c

I think this is definitely working towards the right solution though and I think it would be useful to merge this :heart:.
