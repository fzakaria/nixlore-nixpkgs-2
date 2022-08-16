From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-actions executable updated itself
Date: Tue, 16 Aug 2022 19:55:30 +0000
Message-ID: <187009.c1217096488@nixpkgs.nixlore.dev>
In-Reply-To: <187009@nixpkgs.nixlore.dev>
References: <187009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187009#issuecomment-1217096488
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I coincidentally just updated github-runner on release-22.05:

```
Aug 16 19:29:07 build-worker-03 systemd[1]: Starting GitHub Actions runner...
Aug 16 19:29:07 build-worker-03 m9qqfnqdhn1cpp7vxqs24dm4azgcym2v-github-runner-unconfigure.sh[6855]: Config has changed, removing old runner state.
Aug 16 19:29:07 build-worker-03 m9qqfnqdhn1cpp7vxqs24dm4azgcym2v-github-runner-unconfigure.sh[6855]: The old runner will still appear in the GitHub Actions UI. You have to remove it manually.
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6861]: Configuring GitHub Actions Runner
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6890]: touch: cannot touch '.env': Read-only file system
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6864]: ./env.sh: line 37: .path: Read-only file system
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6864]: ./env.sh: line 32: .env: Read-only file system
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6864]: ./env.sh: line 32: .env: Read-only file system
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: --------------------------------------------------------------------------------
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: |        ____ _ _   _   _       _          _        _   _                      |
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: |       / ___(_) |_| | | |_   _| |__      / \   ___| |_(_) ___  _ __  ___      |
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: |      | |  _| | __| |_| | | | | '_ \    / _ \ / __| __| |/ _ \| '_ \/ __|     |
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: |      | |_| | | |_|  _  | |_| | |_) |  / ___ \ (__| |_| | (_) | | | \__ \     |
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: |       \____|_|\__|_| |_|\__,_|_.__/  /_/   \_\___|\__|_|\___/|_| |_|___/     |
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: |                                                                              |
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: |                       Self-hosted runner registration                        |
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: |                                                                              |
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: --------------------------------------------------------------------------------
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: # Authentication
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: Http response code: NotFound from 'POST https://api.github.com/actions/runner-registration'
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: {"message":"Not Found","documentation_url":"https://docs.github.com/rest"}
Aug 16 19:29:07 build-worker-03 zgxrnwpav3figy05rkhggyyr5bykl220-github-runner-configure.sh[6891]: Response status code does not indicate success: 404 (Not Found).
Aug 16 19:29:07 build-worker-03 systemd[1]: github-runner.service: Control process exited, code=exited, status=1/FAILURE
Aug 16 19:29:07 build-worker-03 systemd[1]: github-runner.service: Failed with result 'exit-code'.
Aug 16 19:29:07 build-worker-03 systemd[1]: Failed to start GitHub Actions runner.
Aug 16 19:29:07 build-worker-03 systemd[1]: github-runner.service: Consumed 441ms CPU time, received 4.3K IP traffic, sent 1.0K IP traffic.
```

Is this related to this bug or rather a candidate for a separate bug report?
