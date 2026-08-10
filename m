From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Mon, 10 Aug 2026 11:36:37 +0000
Message-ID: <217119.c5239592056@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-5239592056
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this PR being merged to bubblewrap make any difference regarding Steam now: [containers/bubblewrap#653](https://github.com/containers/bubblewrap/issues/653)?

No, it does not make any difference. A process in a different user namespace cannot have elevated capabilities in the "init namespace", which is what would be necessary for it to have real-time scheduling or high-priority GPU queues in an unpatched kernel. This is a kernel restriction/limitation, and bubblewrap cannot change it.

Each process is in a stack of user namespaces, with the "init namespace" (the one where your init system runs) outermost in the stack and most-privileged, and each bubblewrap invocation creating a new, inner, less-privileged layer. A process can only have non-trivial capability masks in its innermost (least-privileged) user namespace. In more-privileged user namespaces it always has *no* capabilities, and if it creates a new, less-privileged userns for its child processes then it counts as having *every* capability in that new userns.

(If you think about it, the representation of the capability masks in `/proc/$$/status`, `capget(2)`, `cap_get_proc(3)` and `cap_get_pid(3)` only works because of this restriction. If a process was allowed to have different capabilities in more than one userns, then those interfaces would need to be able to return an array of (namespace, capabilities) pairs, not just a single set of capability masks.)
