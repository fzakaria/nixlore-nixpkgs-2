From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: install info files serially
Date: Tue, 13 Jun 2023 11:28:15 +0000
Message-ID: <229898.c1589112838@nixpkgs.nixlore.dev>
In-Reply-To: <229898@nixpkgs.nixlore.dev>
References: <229898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229898#issuecomment-1589112838
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, this is causing the entire `gcc` build to use only a single core.
> 
> According to the GNU Make manual, [5.4.1 Disabling Parallel Execution](https://www.gnu.org/software/make/manual/make.html#Parallel-Disable) the patch added by this PR marks `install-info` _and all of its prerequisites_ as needing to be built serially. I really don't think that's what we want to do.

Ouch, that indeed was not the intent - I had read that documentation, but assumed it would only run the _direct_ prerequisite builds in parallel, not everything transitively. I _thought_ I had checked that but perhaps not sufficiently/correctly. Will look into this (unless someone beats me to it)
