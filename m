From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services/backup/syncoid: add per-command user option
Date: Sun, 28 Jan 2024 14:39:23 +0000
Message-ID: <208121.c1913619255@nixpkgs.nixlore.dev>
In-Reply-To: <208121@nixpkgs.nixlore.dev>
References: <208121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208121#issuecomment-1913619255
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Honestly, there is no guarantee that, now or in the future, ZFS won't process concurrent sends/receives in the order they were issued in (and not actually concurrently). Also, I think the permissions are only checked when it starts the send/recv of a dataset (or snapshot), not during the transfer of the data.

---

I agree with @lopsided98, though. https://github.com/NixOS/nixpkgs/pull/236729 implements a more elegant approach to solve this issue. That PR unfortunately also still requires quite some work, esp. because it includes some unrelated changes.

Maybe because this PR is quite minimal, and we have confirmation (from @fastfailure) that the problem is affecting not just me, this get's merged for now, still with the longer therm goal of merging #236729?
(I am currently locally applying this patch to `nixos-23.11`/`-unstable`).
