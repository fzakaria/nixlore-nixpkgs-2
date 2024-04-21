From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module/options request: filebrowser
Date: Sun, 21 Apr 2024 17:31:18 +0000
Message-ID: <236165.c2068142813@nixpkgs.nixlore.dev>
In-Reply-To: <236165@nixpkgs.nixlore.dev>
References: <236165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236165#issuecomment-2068142813
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was annoyed by the lack of options as well and created my own File Browser module over the weekend: https://github.com/cimm/nixpkgs/commit/92285eb640d6e78b818022702619732cfb8caf73

Only then did I notice this GitHub issue. I should have searched here before spending the time redoing the same work. :man_facepalming: Ah, well, I learned something in the process and took a slightly different approach. I noticed this issue is almost a year old, so have there been any attempts to get it merged?

- I went for the `DynamicUser = "yes";` approach in the systemd unit. It doesn't need a user, but more importantly, it sandboxes the service. This should improve security but also means the `dataDir` and `database` locations are limited to the `/var/lib/filebrowser` path. I'm not claiming this is better; I never wrote a Nix module before, but it might be interesting to discuss?
- I added all the command line options, maybe this is overkill?
- I `escapeShellArg` all string options to make sure special characters don't break the command.
- I also added a simple test to make sure the service is up.
