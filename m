From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3: don't patch out -Wl,-stack_size,1000000"
Date: Thu, 31 Mar 2022 15:12:32 +0000
Message-ID: <166516.c1084729918@nixpkgs.nixlore.dev>
In-Reply-To: <166516@nixpkgs.nixlore.dev>
References: <166516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166516#issuecomment-1084729918
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that this is a good way. The straightforward revert will break `python310` again and move us away from what the vanilla python does. It would seem like the kitty just should not use this flag to link the shared libraries. Someone could check if Apple's `python-config` reports the -stack_size flag, and if some other python on macOS does that.
