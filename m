From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winePackages: enable mingwSupport in base build
Date: Mon, 15 Feb 2021 15:24:44 +0000
Message-ID: <113146.c779291818@nixpkgs.nixlore.dev>
In-Reply-To: <113146@nixpkgs.nixlore.dev>
References: <113146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113146#issuecomment-779291818
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this is needed to compile wine DLLs in the windows PE format, probably to appeal anti-cheat ~mal~software?
> Can you put the reason for this change in the commit message?

Yep, I'll add it to the commit message.

> Interestingly, the closure size is actually decreasing with this change. Is this the result of stripping?

Both ELFs & PEs are being stripped now and that should cause a decrease overall, even without this option. It just seems like wine is producing smaller binaries when generating PEs (without debug info), but it takes longer to compile. There is no difference in closure dependencies.
