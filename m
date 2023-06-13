From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: install info files serially
Date: Tue, 13 Jun 2023 11:21:26 +0000
Message-ID: <229898.c1589102751@nixpkgs.nixlore.dev>
In-Reply-To: <229898@nixpkgs.nixlore.dev>
References: <229898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229898#issuecomment-1589102751
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this is causing the entire `gcc` build to use only a single core.

According to the GNU Make manual, [5.4.1 Disabling Parallel Execution](https://www.gnu.org/software/make/manual/make.html#Parallel-Disable) the patch added by this PR marks `install-info` *and all of its prerequisites* as needing to be built serially.  I really don't think that's what we want to do.
