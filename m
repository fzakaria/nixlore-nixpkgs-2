From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: optimize setAttrByPath and cleaup imports
Date: Sun, 22 Aug 2021 22:50:50 +0000
Message-ID: <134969.r735616398@nixpkgs.nixlore.dev>
In-Reply-To: <134969@nixpkgs.nixlore.dev>
References: <134969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134969#pullrequestreview-735616398
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The evaluation performance report (see checks) doesn't show an unambiguous improvement.

You can ignore its _cpuTime_ measurement because it's too noisy. The other values are exact, although (peak) _gc-heap-size_ looks suspiciously round. _gc-totalBytes_ shows that this PR generates more garbage on balance currently. It's not a lot though, so I think you can make it negative by inlining, preventing some env allocation.
