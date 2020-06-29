From: "zhenyavinogradov" <zhenyavinogradov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 13.0.1 -> 13.1.0
Date: Mon, 29 Jun 2020 07:25:39 +0000
Message-ID: <91239.c650982659@nixpkgs.nixlore.dev>
In-Reply-To: <91239@nixpkgs.nixlore.dev>
References: <91239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91239#issuecomment-650982659
X-GitHub-Login: zhenyavinogradov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me enabling gitlab-runner module breaks `sleep` command
```
$ readlink $(which sleep)
/nix/store/7zmbb7ryb438jmw9zl8w7k8y6c4zhq3l-gitlab-runner-13.1.0/bin/sleep
$ sleep 1
panic: Couldn't parse duration argument: time: missing unit in duration 1

goroutine 1 [running]:
main.main()
	/build/go/src/gitlab.com/gitlab-org/gitlab-runner/helpers/process/testdata/sleep/main.go:25 +0x5ef
```

And gitlab-runner service reports the same error in logs after registering a runner, though it does not seem critical in this case:
```
Jun 29 07:20:20 nixos gitlab-runner-configure[707]: Registering runner... succeeded                     runner=WzB-EzU1
Jun 29 07:20:20 nixos gitlab-runner-configure[707]: Runner registered successfully. Feel free to start it, but if it's running already the config should be automatically reloaded!
Jun 29 07:20:20 nixos gitlab-runner-configure[713]: panic: Couldn't parse duration argument: time: missing unit in duration 1
Jun 29 07:20:20 nixos gitlab-runner-configure[713]: goroutine 1 [running]:
Jun 29 07:20:20 nixos gitlab-runner-configure[713]: main.main()
Jun 29 07:20:20 nixos gitlab-runner-configure[713]:         /build/go/src/gitlab.com/gitlab-org/gitlab-runner/helpers/process/testdata/sleep/main.go:25 +0x5ef
```
