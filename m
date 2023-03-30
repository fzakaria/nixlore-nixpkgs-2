From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pleroma 2.5.1 crashes at startup
Date: Thu, 30 Mar 2023 07:53:42 +0000
Message-ID: <223518.c1489855429@nixpkgs.nixlore.dev>
In-Reply-To: <223518@nixpkgs.nixlore.dev>
References: <223518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223518#issuecomment-1489855429
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mystery solved :tada:

4e300e071b97e1e3a6ba4d856cc65e5386366f6f is the culprit. It's been merged part of the [last staging-next](https://github.com/NixOS/nixpkgs/pull/221461) run.

Pleroma is definitely broken on unstable. I was lagging 3 days behind and failed to detect that. The NixOS VM test broke though, yet another instance where it'd have been nice to have a notification from hydra :/

We're lucky upstream decided to drop cyrpt at the same time, the two issues were unrelated in the end.

Let's wait for upstream response and act accordingly.

@mweinelt, FYI, we might have some other subtle breakages resulting from 4e300e071b97e1e3a6ba4d856cc65e5386366f6f.

----------------------------------------------------------

In the meantime, you can pin your unstable channel to https://github.com/NixOS/nixpkgs/commit/5f9d1bb572e08ec432ae46c78581919d837a90f6 to get a functional 2.5.1 Pleroma.
