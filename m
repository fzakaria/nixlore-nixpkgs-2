From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail: fix calling ext. applications
Date: Sun, 20 Jun 2021 11:02:08 +0000
Message-ID: <108824.c864536331@nixpkgs.nixlore.dev>
In-Reply-To: <108824@nixpkgs.nixlore.dev>
References: <108824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108824#issuecomment-864536331
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing #127332 I discovered that this PR only resolves this issue for KMail when being run via `kmail`, but not when embedded as a port of `kontact`.
I could just apply these changes to the kontact derivation as well, but that introduces code redundancy and the need to maintain changes for 2 files.

Any ideas for a cleaner solution? One way would be to expose the external KMail dependencies through a `passthru? attribute and then use these in the kontact derivation. But corrently, kontact does not even use kmail as an input :confused:
