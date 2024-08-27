From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Tue, 27 Aug 2024 07:41:52 +0000
Message-ID: <249364.c2311793531@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2311793531
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pitkling I think the idea of getting this built into security.wrappers would make a lot of sense -- if using `security.wrappers`, I can't imagine why one wouldn't expect forked processes to inherit capabilities. I think you've done a great job of explaining the issue in your PR -- would you mind opening an issue for discussion with a few more senior nix devs to see what they think?

@n8henrie I would also say so, although integrating this into security.wrappers might be somewhat subtle and not so simple. I played around a bit and there seem to be some obstacles to get this to work reliably. So I guess discussing this in a separate issue with the corresponding devs seems reasonable. I only first want to wait and see if @robryk confirms [my guess for the cause of this](https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2265028930) in my draft PR #328890 (and maybe sees an immediate solution).

> Hmm, actually is this already supposed to work? https://github.com/NixOS/nixpkgs/commit/e3550208de58dbf1ce92de85fd555674bc00ce82

Kind of, although this does not work in the case of espanso. If I understand the implementation of security.wrappers correctly, the patched line that commit references raises the correct capabilities into the ambient set (to ensure that capabilities are inherited by forks). However, the problem is that espanso drops its capabilities (and with them, the capabilities in the ambient set!) and relies on file capabilities when forking itself (via `/proc/self/exe`) to regain the correct capabilities. Unfortunately, at the time of the fork `proc/self/exe` points to the actual binary (without the file capabilities).
