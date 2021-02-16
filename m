From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] universal-ctags: bump to p5.9.20210124.0 from git tags
Date: Tue, 16 Feb 2021 04:00:34 +0000
Message-ID: <111216.c779565524@nixpkgs.nixlore.dev>
In-Reply-To: <111216@nixpkgs.nixlore.dev>
References: <111216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111216#issuecomment-779565524
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found why it was working for me locally: sandboxing was off. The reason why tests were failing with sandboxing enabled was usage of hardcoded `/bin/echo` in tests:

* https://github.com/universal-ctags/ctags/blob/p5.9.20201206.0/Tmain/utils.sh#L125-L131

@SuperSandro2000, builds are green now, this is ready to go now.
