From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Wed, 22 Sep 2021 15:25:14 +0000
Message-ID: <138741.c925036565@nixpkgs.nixlore.dev>
In-Reply-To: <138741@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#issuecomment-925036565
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Relevant section of man 7 sched:
> 
> > Under group scheduling, a thread's nice value has an effect for
> > scheduling decisions only relative to other threads in the same
> > task group.  This has some surprising consequences in terms of
> > the traditional semantics of the nice value on UNIX systems.  In
> > particular, if autogrouping is enabled (which is the default in
> > various distributions), then employing setpriority(2) or nice(1)
> > on a process has an effect only for scheduling relative to other
> > processes executed in the same session (typically: the same
> > terminal window).
> > Conversely, for two processes that are (for example) the sole
> > CPU-bound processes in different sessions (e.g., different
> > terminal windows, each of whose jobs are tied to different
> > autogroups), modifying the nice value of the process in one of
> > the sessions has no effect in terms of the scheduler's decisions
> > relative to the process in the other session.  A possibly useful
> > workaround here is to use a command such as the following to
> > modify the autogroup nice value for all of the processes in a
> > terminal session:
> > ```
> >       $ echo 10 > /proc/self/autogroup
> > ```
> 
> I can confirm `CONFIG_FAIR_GROUP_SCHED=y`, so this section seems to apply, including the workaround. However, I'm surprised that systemd's Nice would have no effect. Perhaps systemd _does_ get to impose its `Nice` via cgroups and only references `setpriority` as user documentation? I know very little about cgroups and systemd, so my idea may very well be wrong.

As far as I can tell, systemd just uses `setpriority`: https://github.com/systemd/systemd/blob/main/src/core/execute.c#L4024 and https://github.com/systemd/systemd/blob/main/src/basic/process-util.c#L1547. That’s the only place I found where the `nice` value from the `ExecContext` is used in a system call.

The cgroup code does not appear to do anything with it and there is no code writing to any `autogroup` file.
