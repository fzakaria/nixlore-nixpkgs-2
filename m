From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: 3.1.2 -> 3.2.1
Date: Fri, 04 Jun 2021 07:32:03 +0000
Message-ID: <125598.c854441012@nixpkgs.nixlore.dev>
In-Reply-To: <125598@nixpkgs.nixlore.dev>
References: <125598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125598#issuecomment-854441012
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
podman run --rm -it docker.io/alpine
Error: opening seccomp profile failed: open /usr/share/containers/seccomp.json: no such file or directory
```

> https://github.com/containers/podman/releases/tag/v3.2.0
> - The podman info command now includes the path of the Seccomp profile Podman is using, available cgroup controllers, and whether Podman is connected to a remote service or running containers locally.
> - Fixed a bug where setting a custom Seccomp profile via the seccomp_profile option in containers.conf had no effect, and the default profile was used instead.

Not sure if we're supposed to have been shipping `seccomp.json` and the upstream fixes have surfaced this or if the missing file error is actually a bug and the file isn't required by default.

I'll continue with this PR tomorrow and I'll have a dig through the podman code then.
