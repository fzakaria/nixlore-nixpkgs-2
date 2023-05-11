From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: add systemd configuration
Date: Thu, 11 May 2023 00:42:06 +0000
Message-ID: <231108.c1542981290@nixpkgs.nixlore.dev>
In-Reply-To: <231108@nixpkgs.nixlore.dev>
References: <231108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231108#issuecomment-1542981290
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds reasonable.  I'll set it up that way instead...

On 10 May 2023 16:52:12 GMT-03:00, Michele Guerini Rocco ***@***.***> wrote:
>Yes, there is a race and I think the solution is for gnupg to just stop trying to manage the agent itself and let systemd (or any init system, for that matter) do its job. Unfortunately upstream went the other way.
>
>This PR is a reasonable solution, however they officially dropped systemd and already hinted that `--pinentry-program` should not be used and may be removed. So, I would save ourselves some future troubles by configuring `pinentry-program` with /etc/gnupg.conf and let gnupg start the agent.
>
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/231108#issuecomment-1542722975
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
