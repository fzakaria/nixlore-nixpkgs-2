From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] citrix_workspace: 22.07.0 -> 22.12.0
Date: Tue, 25 Oct 2022 07:27:56 +0000
Message-ID: <196585.c1290111998@nixpkgs.nixlore.dev>
In-Reply-To: <196585@nixpkgs.nixlore.dev>
References: <196585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196585#issuecomment-1290111998
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @cawilliamson, I just checked `selfservice.desktop` and it points to `bin/selfservice` which is the same what you execute from the CLI. So if it works from the CLI, then it must be due to your `PATH` or other environment variables which aren't set if you launch the desktop file directly. My conclusion is that our wrapper is incomplete and missing something which fixes the glib-networking issue (obviously, this is loaded somehow dynamically).
