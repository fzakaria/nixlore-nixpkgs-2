From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-settings` app won't launch
Date: Wed, 09 Aug 2023 11:09:57 +0000
Message-ID: <248119.c1671125951@nixpkgs.nixlore.dev>
In-Reply-To: <248119@nixpkgs.nixlore.dev>
References: <248119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248119#issuecomment-1671125951
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like wayland is supposed to print a useful message, but that isn't happening for some reason.

After grabbing a debugging-enabled version of the wayland client I tracked down the issue to be similar to https://github.com/swaywm/sway/issues/6717, where the app isn't properly checking if the offered wayland interface is newer than it can support.

It should be fairly easy to create a patch for nvidia-settings to fix this.
