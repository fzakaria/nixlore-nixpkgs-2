From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.libgcc: fix build
Date: Sun, 17 Oct 2021 19:43:44 +0000
Message-ID: <141993.c945183324@nixpkgs.nixlore.dev>
In-Reply-To: <141993@nixpkgs.nixlore.dev>
References: <141993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141993#issuecomment-945183324
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

I think the issue here is that the build system is using -fno-PIE for some objects. When PIE is enabled, our linker tries to use -pie, and can't tell that these objects don't support it. I don't know a good solution for this, so disabling it for the whole package seems like the best we can do.
