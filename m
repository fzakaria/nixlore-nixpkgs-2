From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] minecraft-server: add declarative setting for ops.json
Date: Tue, 14 Jul 2020 14:46:27 +0000
Message-ID: <92711.c658223263@nixpkgs.nixlore.dev>
In-Reply-To: <92711@nixpkgs.nixlore.dev>
References: <92711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92711#issuecomment-658223263
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current `.declarative` design seems to block backward compatibility as any future components being "declarativized" is gonna to forcefully override it. Moreover, it yields file permission error because of the existence of `.devlarative` will not `chmod +w` the newly added file.
Also, if any part of the declarative files which need write permission got accidentally deleted, it would not work even after rebuild, since `chmod` will not be executed. This means there is a flaw in current design itself as well.
I think we should come up with a better mechanism for declarative file components management to both address backward compatibility and robustness.
