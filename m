From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Sun, 28 Jan 2024 12:12:32 +0000
Message-ID: <258371.c1913575772@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-1913575772
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it still happens with `systemd 255.2`:

```
Jan 28 13:07:36 chateau systemd[1]: rosenpass.service: User lookup succeeded: uid=61692 gid=61692
Jan 28 13:07:36 chateau (ss-start)[9261]: Found cgroup2 on /sys/fs/cgroup/, full unified hierarchy
Jan 28 13:07:36 chateau (ss-start)[9261]: Found cgroup2 on /sys/fs/cgroup/, full unified hierarchy
Jan 28 13:07:36 chateau systemd[1]: systemd-journald.service: Got notification message from PID 1927 (FDSTORE=1)
Jan 28 13:07:36 chateau systemd[1]: systemd-journald.service: Trying to stash fd for dev=0:8/inode=45490
Jan 28 13:07:36 chateau systemd[1]: systemd-journald.service: Added fd 304 (stored) to fd store.
Jan 28 13:07:36 chateau (ss-start)[9261]: Successfully forked off '(sd-mkdcreds)' as PID 9269.
Jan 28 13:07:36 chateau (sd-mkdcre[9269]: Changing mount propagation /dev (MS_REC|MS_SLAVE "")
Jan 28 13:07:36 chateau (sd-mkdcre[9269]: Bind-mounting /run/credentials/rosenpass.service on /dev/shm (MS_BIND|MS_REC "")...
Jan 28 13:07:36 chateau (sd-mkdcre[9269]: Changing mount flags /dev/shm (MS_NOSUID|MS_NODEV|MS_NOEXEC|MS_REMOUNT|MS_NOSYMFOLLOW|MS_BIND "")...
Jan 28 13:07:36 chateau (sd-mkdcre[9269]: Failed to write credential 'pqpk': No space left on device
Jan 28 13:07:36 chateau (ss-start)[9261]: (sd-mkdcreds) failed with exit status 1.
Jan 28 13:07:36 chateau (ss-start)[9261]: rosenpass.service: Failed to set up credentials: Protocol error
Jan 28 13:07:36 chateau systemd[1]: systemd-journald.service: Received EPOLLHUP on stored fd 304 (stored), closing.
Jan 28 13:07:36 chateau systemd[1]: Received SIGCHLD from PID 9261 ((ss-start)).
Jan 28 13:07:36 chateau systemd[1]: Child 9261 ((ss-start)) died (code=exited, status=243/CREDENTIALS)
Jan 28 13:07:36 chateau systemd[1]: rosenpass.service: Child 9261 belongs to rosenpass.service.
```
