From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Attempt to source .profile if .xprofile not found
Date: Mon, 15 Aug 2022 16:41:00 +0000
Message-ID: <185987.c1215334504@nixpkgs.nixlore.dev>
In-Reply-To: <185987@nixpkgs.nixlore.dev>
References: <185987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185987#issuecomment-1215334504
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at https://www.gnu.org/software/bash/manual/html_node/Bash-Startup-Files.html and it looks like bash already loads `~/.profile` if it exists. Putting it in `/etc/profile` might actually break some setups as bash would then load it twice and probably not all `.profile`s are idempotent.

If bash didn't load `~/.profile` and it had to be in `/etc/profile`, I would agree with your suggestion.

Also, I'm quite afraid it would rekindle the conversation #5200, which still has no conclusion, and block this PR indefinitely :fearful:
