From: "kirinnee" <kirinnee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub runner failing
Date: Mon, 14 Feb 2022 09:23:52 +0000
Message-ID: <158970.c1038848832@nixpkgs.nixlore.dev>
In-Reply-To: <158970@nixpkgs.nixlore.dev>
References: <158970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158970#issuecomment-1038848832
X-GitHub-Login: kirinnee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. The problem does not lie with setting up, but after setting up. Anything running within the scope of `nix-shell` will face the `glibc` problem. 

However, running the same script with a self-hosted runner installed not via `nix` package manager does not face this issue.

[Here](https://github.com/kirinnee/github-runner-nix-minimal-reproduction) is a repository with minimal reproduction, you see the error within [Actions Tab](https://github.com/kirinnee/github-runner-nix-minimal-reproduction/runs/5181219473?check_suite_focus=true#step:3:1). 

If it would help, I would love to give you SSH access to the machine, I'll just need your public key.

The machine installed with `docker` using `apt` and `github-runner` via 
```sh
nix-env -i github-runner
```

This is the exact script to start the runner (with the token replaced with `x`):
```sh
#!/bin/sh

export RUNNER_ROOT=`pwd`
config.sh --name "selfhosted-test" --unattended --disableupdate --work "_work" --url https://github.com/kirinnee/github-runner-nix-minimal-reproduction --token ADZ7XXXXXXXXXXXXXXXXXXXXXXXXX --replace
echo $RUNNER_ROOT
run.sh 
```

Here is the nix status info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-97-generic, Ubuntu, 20.04.3 LTS (Focal Fossa)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
 
 Thank you again, for your time.
