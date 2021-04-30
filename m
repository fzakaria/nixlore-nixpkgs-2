From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: chmod leaves opportunity to leak secrets
Date: Fri, 30 Apr 2021 18:07:21 +0000
Message-ID: <121293.c830269597@nixpkgs.nixlore.dev>
In-Reply-To: <121293@nixpkgs.nixlore.dev>
References: <121293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121293#issuecomment-830269597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know about install, but I think mkdir -m will not set the permissions if the directory already exists (so configured vs actual permissions might diverge).

Yes, if `-p` is used existing directories will not be changed. If it's not used, it will just cause an error.
`install -dm` *will* change the permissions of an existing directory though.
