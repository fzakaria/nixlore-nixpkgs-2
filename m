From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Journalctl spam with 1/sec 'cupsd[1394]: Expiring subscriptions'
Date: Sun, 08 Jan 2023 21:47:21 +0000
Message-ID: <195090.c1374935073@nixpkgs.nixlore.dev>
In-Reply-To: <195090@nixpkgs.nixlore.dev>
References: <195090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195090#issuecomment-1374935073
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two observations:

https://sourcegraph.com/github.com/OpenPrinting/cups/-/blob/scheduler/main.c?L978-985 looks buggy. I expect something like `expire_time = current_time + 600`, e.g. to expire subscriptions every 10 minutes. Currently, the main loop will always expire subscriptions because current_time should always be greater than expire_time.

However, more importantly for NixOS: epoll_wait on my system always gets called with a timeout of 1 second. It would be interesting what [select_timeout](https://sourcegraph.com/github.com/OpenPrinting/cups/-/blob/scheduler/main.c?L1638-1788) returns. I run Cups on a laptop and don't want extra unnecessary wakeups. It would be nice, if I could just gdb-attach to cupsd and "b select_timeout" but I haven't figured out how I use cupsd debug symbols yet to inspect the "why" variable that is conveniently set by select_timeout.

Also for some weird reason, on my system restarting cups twice fixes the issue, at least temporarily.
