From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: configure repository and install git-lfs purely
Date: Sat, 01 May 2021 18:36:46 +0000
Message-ID: <120270.c830675931@nixpkgs.nixlore.dev>
In-Reply-To: <120270@nixpkgs.nixlore.dev>
References: <120270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120270#issuecomment-830675931
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be a bad idea in general: this will tie a repo to an old git-lfs - does the git-lfs install command update the existing hook if there's one already there? How will users know they need to run it again?

If you just install the hook every time using a shell hook (and it overwrites the old path), then I think it makes sense to have this feature, but behind a flag or something so that it isn't the default behaviour.
