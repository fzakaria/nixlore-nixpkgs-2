From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane_backends: disable parallel install
Date: Mon, 10 Apr 2023 09:31:15 +0000
Message-ID: <225339.c1501605825@nixpkgs.nixlore.dev>
In-Reply-To: <225339@nixpkgs.nixlore.dev>
References: <225339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225339#issuecomment-1501605825
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having been trying to work this out today separately, I found the following comment suggesting the generation of this file is an issue with how they use libtool:

https://gitlab.com/sane-project/backends/-/blob/90cc6b1fb73212cec32196d4c0a66568b2130eec/backend/Makefile.am#L114-116

It'd seem the file is getting regenerated some time after that `rm` with parallel install.
