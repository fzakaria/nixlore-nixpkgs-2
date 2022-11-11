From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mastodon: updates could be handled better
Date: Fri, 11 Nov 2022 15:43:28 +0000
Message-ID: <200221.c1311856258@nixpkgs.nixlore.dev>
In-Reply-To: <200221@nixpkgs.nixlore.dev>
References: <200221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200221#issuecomment-1311856258
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two issues are apparent with using SIGUSR1, but both are solvable:

* SIGUSR1 is asynchronous, so it can't be known when the restart is completed. However, Puma (the web server implementation handling SIGUSR1) supports using a control socket instead: https://github.com/puma/puma#controlstatus-server
* With Nix, the new Mastodon package will be at a different path. Puma's solution to this issue is that if the config file specifies the application directory (instead of having it default to the working directory) then that can be a symlink, and the symlink will be resolved at each restart: https://github.com/puma/puma/blob/master/docs/restart.md#additional-notes-1
