From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Use schedutil by default
Date: Thu, 09 Jun 2022 14:08:01 +0000
Message-ID: <177022.c1151167687@nixpkgs.nixlore.dev>
In-Reply-To: <177022@nixpkgs.nixlore.dev>
References: <177022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177022#issuecomment-1151167687
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this isn't exactly ideal and we should use schedutil by default like arch does since linux [4.9](https://aur.archlinux.org/cgit/aur.git/tree/config?h=linux-lts49).

Could you substantiate this choice or refer to arch's reasoning for this change?

In latency sensitive use cases, you may want to run at max frequency and rush to an idle state as the power management strategy. The current default is in line with that, and changing it would cause regressions in latency for some portion of users.

Perhaps it would make sense to have different defaults for server configurations as opposed to user devices? It would make sense to set the default at boot time via NixOS options. (if we don't already?)
