From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache-kafka connected to local zookeeper often fails to start up
Date: Thu, 17 Jun 2021 14:58:22 +0000
Message-ID: <127226.c863312884@nixpkgs.nixlore.dev>
In-Reply-To: <127226@nixpkgs.nixlore.dev>
References: <127226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127226#issuecomment-863312884
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make this more clear, I don't think this is an issue with _startup_ of the two units as much as _shutdown_: If both units get stopped during a reboot, my suspicion is that zookeeper stops before kafka can deregister itself, leading to old registrations sitting around, which then prevent a successful startup until zookeeper has had a chance to clean out old sessions (10min into bootup or whatever the session timeout is).
