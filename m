From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Thu, 13 Jan 2022 15:31:34 +0000
Message-ID: <130297.c1012245994@nixpkgs.nixlore.dev>
In-Reply-To: <130297@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#issuecomment-1012245994
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada The question is: You switched to `services.epmd.enable = true;`, but apparently did not change flags passed to Plausible. Does that not mean that every time Plausible starts, it still continues to start its own `epmd` in addition to the one started by the NixOS service?

Or is there some automatic detection in Plausible that checks whether an epmd is already running on the machine?
