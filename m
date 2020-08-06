From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: Added option `sandbox` to be able to disable systemd sanboxing
Date: Thu, 06 Aug 2020 07:33:58 +0000
Message-ID: <94756.r462256869@nixpkgs.nixlore.dev>
In-Reply-To: <94756@nixpkgs.nixlore.dev>
References: <94756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94756#pullrequestreview-462256869
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think we should have a `sandbox` flag for every systemd service. We introduce "sandboxing" in many services now. It's not a boolean flag, some features might not work in docker, some features might work in lxd. If systemd features don't work in LXD containers we should disable them in general for LXD instead of introducing a flag in every service.
