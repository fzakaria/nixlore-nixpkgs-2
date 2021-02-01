From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: version 20.10.2, using --host=fd:// gives socket error
Date: Mon, 01 Feb 2021 16:06:23 +0000
Message-ID: <111578.c770966581@nixpkgs.nixlore.dev>
In-Reply-To: <111578@nixpkgs.nixlore.dev>
References: <111578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111578#issuecomment-770966581
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried with an explicit `systemctl start docker.socket`, this fixes the issue. Looking at logs of `docker.socket`:
```
Feb 01 16:17:44 asd systemd[1]: docker.socket: Socket service docker.service already active, refusing.
Feb 01 16:17:44 asd systemd[1]: Failed to listen on Docker Socket for the API.
```
This happened the first time it tried to start docker. I think this is a race in startup, docker starts before the socket, prevents `docker.socket` from starting, then `docker.socket` start fails with this error.

According to systemd docs:
> No implicit WantedBy= or RequiredBy= dependency from the socket to the service is added. This means that the service may be started without the socket, in which case it must be able to open sockets by itself. To prevent this, an explicit Requires= dependency may be added.

So perhaps we just need to add a `Requires=docker.socket` line to `docker.service`?
