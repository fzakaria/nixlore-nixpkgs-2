From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Thu, 15 Jun 2023 15:16:29 +0000
Message-ID: <237544.c1593269119@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1593269119
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  On the account of the crash when both postgres and gitea are updated, I do think that however using requires fixes the problem. Because postgres is a service of type notify, systemd will wait until it is fully started before starting gitea.

`requires` does not help here. `after` does the same thing (when started at the same time, which is the case during an upgrade), it also waits until the service is fully started. There is no difference. `requires` is not needed for that. This assumption is not correct.

Here is the passage from the doc again:

>  … while Before= ensures that the configured unit is started before the listed unit begins starting up, After= ensures the opposite, that the listed unit is fully started up before the configured unit is started.

So `requires` did not fix your problem at all. If it happened with `after` it will happen with `requires` as well. This did not fix your problem it just added several new ones. The restart actually did take care of the problem:

> It's not a problem as gitea just restarted, but it's just a bit surprising.

So as stated previously, with just `after` everything works as expected in the manual and automatic case. Just like how you like it to be. `requires` does not add anything to this. We don’t know why it failed once for you, but `requires` does not do what you think here. You added it based on this assumption:

> From memory, requires will wait until the required service is fully started while after just makes sure the service is started after.

Which is not true. After already does that.

I guess that it failed for another reason than PostgreSQL not being ready. There are many reasons for it, it however got covered by the restart anyways.
