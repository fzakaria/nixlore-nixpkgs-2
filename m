From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub runner failing
Date: Mon, 14 Feb 2022 08:46:35 +0000
Message-ID: <158970.c1038809977@nixpkgs.nixlore.dev>
In-Reply-To: <158970@nixpkgs.nixlore.dev>
References: <158970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158970#issuecomment-1038809977
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the error at the frontend intended after setting RUNNER_ROOT?

You can ignore that.

I did a basic test on Ubuntu using Nix: the service configures and runs without issues. A minimal workflow also succeeded.

Here's what I did:

```ShellSession
export RUNNER_ROOT=`pwd`
./result/bin/config.sh --unattended --disableupdate --work "$(mktemp -d)" --url 'https
://github.com/user/repo' --token "ADS7XXXXXXXXXXXXXXXXXXXXXXXXX" --name "selfhosted-test" --replace
# Make sure RUNNER_ROOT is still set
./result/bin/runsvc.sh
```
