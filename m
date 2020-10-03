From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano package not working once installed
Date: Sat, 03 Oct 2020 21:37:37 +0000
Message-ID: <91431.c703167886@nixpkgs.nixlore.dev>
In-Reply-To: <91431@nixpkgs.nixlore.dev>
References: <91431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91431#issuecomment-703167886
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@krtab nah, you just create a PR and the discussion happens there. If people don't like it in the end, they don't merge it.

Further to this issue, I think any dependence on an environment variable should be avoided. Environment variables are somewhat controllable through wrapping when the package is a binary/executable, but for a python module we have no way of knowing/controlling what the env is going to look like when theano is used. And we shouldn't expect people using a nix-provided theano to have to make any special provisions env-wise to make their application work.

To me it seems we should be trying to avoid using a wrapped compiler at all in this package.
