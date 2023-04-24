From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: add {Allow,Deny}{Users,Groups} settings
Date: Mon, 24 Apr 2023 01:18:48 +0000
Message-ID: <227442.c1519240731@nixpkgs.nixlore.dev>
In-Reply-To: <227442@nixpkgs.nixlore.dev>
References: <227442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227442#issuecomment-1519240731
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Reading the openssh source code, for the above four directives the value indeed gets appended if it appears multiple time ...  but not for e.g. the Macs directive ([see here](https://github.com/openssh/openssh-portable/blob/ac383f3a5c6f529a2e8a5bc44af79a08c7da294e/servconf.c#L1902)), where it simply skips any further values.

Yeah openssh is inconsistent with this, which is quite annoying. Enabling `listsAsDuplicateKeys = true`  means that scattering different `settings.Port` across files, ssh would now listen on all of them instead of erroring out because of different values (I think). Which is why I had stopped investigating :(
