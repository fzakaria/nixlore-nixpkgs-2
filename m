From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Make drop-ins less strict
Date: Sun, 26 Dec 2021 18:47:47 +0000
Message-ID: <150897.c1001226853@nixpkgs.nixlore.dev>
In-Reply-To: <150897@nixpkgs.nixlore.dev>
References: <150897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150897#issuecomment-1001226853
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the code has been approved by two people it's probably a good time to tell that I'm likely not going to continue this effort. As mentioned by @primeos the logic is quite a lot more complicated and a private discussion with @andir led to me not wanting to go this route anymore. Instead of doing the fingerprinting this way, we should properly parse the unit and its overrides properly and see if the contents match. This would prevent restarting from changed option order, comments, stdenv rebuilds, …. Also this would allow us to refine the reload logic by having `X-Reload-Triggers` that reload the unit when changed as opposed to restarting it.

As with the motivation that you found lacking - there was never really any. My only goal was to be more correct and not impose unnecessary restrictions for developers of modules.
