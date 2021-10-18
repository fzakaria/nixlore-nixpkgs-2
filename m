From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-rebuild switch silently fails when out of RAM
Date: Mon, 18 Oct 2021 00:21:04 +0000
Message-ID: <135033.c945226918@nixpkgs.nixlore.dev>
In-Reply-To: <135033@nixpkgs.nixlore.dev>
References: <135033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135033#issuecomment-945226918
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One challenge is that the process is going to be SIGKILL'd if it dies due to OOM. No way to catch that. But! The return code will be non-zero. Perhaps you should ensure that you are checking the return code when you do a rebuild.
