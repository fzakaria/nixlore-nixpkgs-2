From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Proton games don't start anymore
Date: Fri, 23 Jul 2021 09:00:35 +0000
Message-ID: <130699.c885499820@nixpkgs.nixlore.dev>
In-Reply-To: <130699@nixpkgs.nixlore.dev>
References: <130699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130699#issuecomment-885499820
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying it with Proton 5.0

That's not related to this issue. This issue involves a bug in the pressure-vessel container framework, which is used with Proton 5.13+ but not with 5.0, and the failure mode is different. In this issue, Proton doesn't get run at all; in your issue, Proton runs but the game doesn't work.

Your issue is either a bug in NixOS' Steam packaging, or a bug in Proton 5.0. Please follow Proton's debugging steps (involving `PROTON_LOG=1`).

> STEAM_LINUX_RUNTIME_VERBOSE=1 STEAM_LINUX_RUNTIME_LOG=1

Those environment variables are used by the container framework. Proton 5.0 doesn't use the container framework, so it is normal that you don't get a log from doing this.
