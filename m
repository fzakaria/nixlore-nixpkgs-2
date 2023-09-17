From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Sun, 17 Sep 2023 01:33:41 +0000
Message-ID: <247343.r1630028798@nixpkgs.nixlore.dev>
In-Reply-To: <247343@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#pullrequestreview-1630028798
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation is a bit indirect. `curlAddress` relies on the precise context in which its used later in the module. It could break if someone made a seemingly innocuous change, e.g. quoting the address in the `curl` command.

You could improve this by creating a function to generate the curl arguments for a call to a given API path.
