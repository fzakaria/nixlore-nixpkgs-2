From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/github-runner: add support for ephemeral and PAT registrations
Date: Thu, 21 Jul 2022 14:52:38 +0000
Message-ID: <182189.r1046678010@nixpkgs.nixlore.dev>
In-Reply-To: <182189@nixpkgs.nixlore.dev>
References: <182189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182189#pullrequestreview-1046678010
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried this with an existing runner + registration token and got an error upon switching:

```text
Jul 21 07:49:28 hostname l42ych29m0nprh8m9c6fjnhxpc6m18n4-github-runner-unconfigure.sh[390651]: Config has changed, removing old runner state.
Jul 21 07:49:28 hostname l42ych29m0nprh8m9c6fjnhxpc6m18n4-github-runner-unconfigure.sh[390651]: The old runner will still appear in the GitHub Actions UI. You have to remove it manually.
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390694]: Configuring GitHub Actions Runner
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390750]: touch: cannot touch '.env': Read-only file system
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390706]: ./env.sh: line 37: .path: Read-only file system
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390706]: ./env.sh: line 32: .env: Read-only file system
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390706]: ./env.sh: line 32: .env: Read-only file system
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: --------------------------------------------------------------------------------
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: |        ____ _ _   _   _       _          _        _   _                      |
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: |       / ___(_) |_| | | |_   _| |__      / \   ___| |_(_) ___  _ __  ___      |
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: |      | |  _| | __| |_| | | | | '_ \    / _ \ / __| __| |/ _ \| '_ \/ __|     |
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: |      | |_| | | |_|  _  | |_| | |_) |  / ___ \ (__| |_| | (_) | | | \__ \     |
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: |       \____|_|\__|_| |_|\__,_|_.__/  /_/   \_\___|\__|_|\___/|_| |_|___/     |
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: |                                                                              |
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: |                       Self-hosted runner registration                        |
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: |                                                                              |
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: --------------------------------------------------------------------------------
Jul 21 07:49:28 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: # Authentication
Jul 21 07:49:29 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: Http response code: NotFound from 'POST https://api.github.com/actions/runner-registration'
Jul 21 07:49:29 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: {"message":"Not Found","documentation_url":"https://docs.github.com/rest"}
Jul 21 07:49:29 hostname 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: Response status code does not indicate success: 404 (Not Found).
Jul 21 07:49:29 e31230v5 8zgj59zz8k5ch3ary39kbsx3yj7jx3bh-github-runner-configure.sh[390753]: Response status code does not indicate success: 404 (Not Found).
```

`services.github-runner.replace = true;` is set, so this _should_ continue to work.
