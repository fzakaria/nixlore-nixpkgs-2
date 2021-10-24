From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package k3s-killall.sh script
Date: Sun, 24 Oct 2021 10:42:42 +0000
Message-ID: <98090.c950300815@nixpkgs.nixlore.dev>
In-Reply-To: <98090@nixpkgs.nixlore.dev>
References: <98090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98090#issuecomment-950300815
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank you're right, thanks. I forgot about the containers usually left running, which makes sense. We should provide these scripts on NixOS.

It's a bit annoying they're generated and only contained in the `install.sh` script.

I'd be a bit hesitant to copy them over, and manually keep them in sync. It'll drift over time (which can even be seen in their own repository, if you diff `install.sh` and `package/rpm/install.sh`).

Maybe we can PR something into their repository, extend the `install.sh` script to provide more `INSTALL_K3S_SKIP_*` flags, so that we can effectively only run `create_killall` - and add this into our packaging process.
