From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Fri, 20 May 2022 16:45:48 +0000
Message-ID: <173702.c1133113864@nixpkgs.nixlore.dev>
In-Reply-To: <173702@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#issuecomment-1133113864
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I belive most of these checkFlags are added by me. Sorry about that.
> 
> The following packages also need to fix:
> 
> * kube-router
> * temporal
> * goconvey
> * mysqld_exporter
> * docker-credential-gcr
> * cloud-sql-proxy
> 
> I would like to help to fix it.

You may opt for dropping `checkFlags = [ "-short" ];` from these in the master and re-enable tests for their subdirectories. I'm fairly certain they won't break, otherwise it'd be caught by the previous staging-next Hydra run.
