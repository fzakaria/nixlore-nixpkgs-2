From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Thu, 10 Nov 2022 11:24:10 +0000
Message-ID: <158486.c1310138393@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1310138393
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just notice that the `<someprogram> path` directives have been removed from `apptainer.conf` (file: [apptainer/apptainer pkg/util/apptainerconf/config.go](https://github.com/apptainer/apptainer/blob/v1.1.3/pkg/util/apptainerconf/config.go#L78]), issue: https://github.com/apptainer/apptainer/issues/493, PR: https://github.com/apptainer/apptainer/pull/552). (@SuperSandro2000 was right when suggesting that there should be a warning when the substitution target isn't found.)

It seems to be related to a PR made in sylabs/singularity.(issue: https://github.com/sylabs/singularity/issues/178, PR: https://github.com/sylabs/singularity/pull/272) and cherry-picked by hpcng/singularity (now apptainer/singularity), https://github.com/apptainer/singularity/pull/6224), and that it affects sylabs/singularity, apptainer/singularity and apptainer/apptainer.

Not sure if the `<someprogram> path` directives have also been deprecated in sylabs/singularity, but from https://github.com/sylabs/singularity/issues/178#issuecomment-886964582, it would fall back to searching inside `PATH` if the executable path isn't defined in the configuration after the fix. As a result, our best bet is to throw those executable path into the `defaultPath` substitution.

I'm preparing for the midterm and would not be able to work on that this week.
