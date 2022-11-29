From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-validate-icon re-runs itself in sandbox using unwrapped binary
Date: Tue, 29 Nov 2022 21:14:37 +0000
Message-ID: <203506.c1331317948@nixpkgs.nixlore.dev>
In-Reply-To: <203506@nixpkgs.nixlore.dev>
References: <203506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203506#issuecomment-1331317948
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I ran it with ptrace and found it tries to run itself in a bwrap container, but uses the .wrapped binary. Then I found in source code it has a `--sandbox` argument that is probably used by portal, I tried to run it with `--sandbox` and it indeed complains it can't find itself in .wrapped variant...
