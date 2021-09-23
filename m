From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Thu, 23 Sep 2021 19:36:08 +0000
Message-ID: <138741.c926098202@nixpkgs.nixlore.dev>
In-Reply-To: <138741@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#issuecomment-926098202
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand https://unix.stackexchange.com/questions/340283/using-and-understanding-systemd-scheduling-related-options-in-a-desktop-context/515893#515893 correctly, the `Nice` setting is useful as long autogrouping has been disabled *and* there is not a single service using *any* of `CPUAccounting`, `CPUWeight`, `StartupCPUWeight`, `CPUShares` or `StartupCPUShares`.

An alternative to completely removing the `daemonNiceLevel` option could be to just add a note that it is useless under normal circumstances and only has an effect if both autogrouping has been disabled *and* per‐service CPU control is not being used.
