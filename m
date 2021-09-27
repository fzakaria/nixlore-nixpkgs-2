From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: init at 3.88.4
Date: Mon, 27 Sep 2021 13:17:32 +0000
Message-ID: <139454.c927866198@nixpkgs.nixlore.dev>
In-Reply-To: <139454@nixpkgs.nixlore.dev>
References: <139454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139454#issuecomment-927866198
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtrees FYI, if you get to try it, you might find a warning regarding secret storage. This is intended if you don't have a keychain installed :).

Regarding building from source, I tried, but the main issue I got into is that as this is a JavaScript project, I generally use `node2nix` to build it. One of the problems is that the package lock file has an empty key which makes it unrecognizable. So, if I try to run with only the `package.json`, besides adapting one of the dependencies URLs (the `opsec` library), there is a dependency out of the project reach that fails.

The other option would be getting the `tar` file from the releases section at their repo, but I honestly couldn't execute the binary through NixOS. That's why I went with the AppImage, just to have something done, but in case someone can build it or set up the tar successfully, then it's just a matter of adapting it.
