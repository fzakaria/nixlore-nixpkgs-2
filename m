From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-cpufreq: init module
Date: Mon, 25 Jan 2021 14:36:43 +0000
Message-ID: <109065.c766859294@nixpkgs.nixlore.dev>
In-Reply-To: <109065@nixpkgs.nixlore.dev>
References: <109065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109065#issuecomment-766859294
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that auto-cpufreq prints a giant amount of info like current distro, kernel, cpu state and more. The file grows about 1-2KB every 5 seconds, and it got to 126MB on my laptop. letting journald take care of the log rotation would have clogged the logs with not very critical info. With my changes to upstream, the file clears itself after every refresh so the size remains at around 1-2KB max.
