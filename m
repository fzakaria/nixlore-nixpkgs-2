From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: ssh is using the system global ssh_config, and a non-sensical location for known_hosts
Date: Mon, 02 Oct 2023 21:53:51 +0000
Message-ID: <258678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258678
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am losing my mind with GitHub Actions.

This current issue feels like it might be a mis-configuration issue with our GitHub Runner service.

When I'm trying to use `git push`... over SSH, I'm having issues with host key verification issues.

Adding a `-vvv` revealed that SSH is:

1. Trying to load my global SSH configuration.
2. Trying to load SSH Host keys from a non-sensical location instead of the runner's home dir

```
debug1: Reading configuration data /etc/ssh/ssh_config
debug1: /etc/ssh/ssh_config line 5: Applying options for *
debug2: resolving "github.com" port 22
debug1: Connecting to github.com [140.82.113.3] port 22.
debug1: Connection established.
debug1: identity file /run/secrets/github-colebot-sshkey type 3
debug1: identity file /run/secrets/github-colebot-sshkey-cert type -1
debug1: Local version string SSH-2.0-OpenSSH_9.4
debug1: Remote protocol version 2.0, remote software version babeld-70f1bac9
debug1: compat_banner: no match: babeld-70f1bac9
debug2: fd 3 setting O_NONBLOCK
debug1: Authenticating to github.com:22 as 'git'
debug1: load_hostkeys: fopen /.ssh/known_hosts: No such file or directory
debug1: load_hostkeys: fopen /.ssh/known_hosts2: No such file or directory
```

cc: @veehaitch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258678
