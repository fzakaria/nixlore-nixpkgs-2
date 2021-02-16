From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable kcmp() system call
Date: Tue, 16 Feb 2021 08:53:36 +0000
Message-ID: <113236.c779684673@nixpkgs.nixlore.dev>
In-Reply-To: <113236@nixpkgs.nixlore.dev>
References: <113236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113236#issuecomment-779684673
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As written in this PR, `features.criu` doesn't change anything on newer kernels and that seems wrong (by looking at the diff; I don't know anything about criu really).

`features.criu` doesn't do anything on newer kernels because checkpoint/restore is always available. The diff looks ok from my end, what issue you do you see?

I refrained from enabling checkpoint/restore by default on older kernels, because there it probably was hidden on purpose behind `EXPERT` and might have issues. People who ask for it using `programs.criu.enable` still get the support either way.
