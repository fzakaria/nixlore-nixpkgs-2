From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: cloud connection issues
Date: Sun, 20 Jun 2021 21:07:27 +0000
Message-ID: <127375.c864612032@nixpkgs.nixlore.dev>
In-Reply-To: <127375@nixpkgs.nixlore.dev>
References: <127375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127375#issuecomment-864612032
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> claim patch: I think you don't patch the path to netdatacli

Instead of patching that path, my PR removes the line that removes the `sbin` directory that contains the `netdatacli` command.

> pem permissions: no, I had to that manually

Weird, I just copied the default claim command from the Web UI and all the generated files seem to have the correct owners and permissions.

> journald: Odd - I used pkgs.override to get the unstable netdata pkg into 21.05 and the module definition...

Sorry about that, you are correct. I had made a config change that set the logs to all go into syslog for debugging and just forgot about it. Interestingly enough, the example Netdata configuration shown in the `configuration.nix` manual also contains these settings, so maybe they should be made the default.
