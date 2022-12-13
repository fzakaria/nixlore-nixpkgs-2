From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.7 -> 1.8
Date: Tue, 13 Dec 2022 22:15:26 +0000
Message-ID: <203221.c1349876128@nixpkgs.nixlore.dev>
In-Reply-To: <203221@nixpkgs.nixlore.dev>
References: <203221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203221#issuecomment-1349876128
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added an untested WIP commit for how the `cap_sys_nice` part could look like so that we have something more concrete to talk about / discuss (I didn't spend much thought on it).
I guess the main questions to start with are:
1) Do we want to give `cap_sys_nice` to Sway by default and
2) Do we need a new module option to disable that behaviour

IMO (I'll have to think more about it though):

1) Yes. Just don't make it inheritable.
2) Maybe (as not everyone might like it). Would be nice to avoid it or reuse another option for a more minimal wrapper.

From capabilities(7):
```
       CAP_SYS_NICE
              * Lower the process nice value (nice(2), setpriority(2)) and change the nice value for arbitrary processes;
              * set real-time scheduling policies for calling process, and set scheduling policies and priorities for arbitrary processes (sched_setscheduler(2), sched_setparam(2), sched_setattr(2));
              * set CPU affinity for arbitrary processes (sched_setaffinity(2));
              * set I/O scheduling class and priority for arbitrary processes (ioprio_set(2));
              * apply migrate_pages(2) to arbitrary processes and allow processes to be migrated to arbitrary nodes;
              * apply move_pages(2) to arbitrary processes;
              * use the MPOL_MF_MOVE_ALL flag with mbind(2) and move_pages(2).
```

And the whole wrapper situation and implementation is getting a bit out of hand (I guess we should definitely try to make it simpler at some point).
