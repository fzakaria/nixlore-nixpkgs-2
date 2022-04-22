From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Fri, 22 Apr 2022 10:23:59 +0000
Message-ID: <169613.c1106343352@nixpkgs.nixlore.dev>
In-Reply-To: <169613@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#issuecomment-1106343352
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@QuantMint that's why it's not enabled on the root slice.
As far as I understand the documentation, only units in cgroups that are configured to use oomd will be killed.
Since enabling oomd for -.slice is opt-in, the module doesn't really do anything until a slice/service is configured to be killed.

Please correct me if I'm wrong.

**Edit**: That's also why I added the option for system.slice. I think that is a less intrusive way for users to experiment with it.
