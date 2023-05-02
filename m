From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 02 May 2023 20:53:56 +0000
Message-ID: <216245.c1532136455@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1532136455
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The coredumpd log you posted (to greetd) contains a stack trace ending in raise, which indicates this is an assertion failure. These are accompanied by the assert message being written to stdout. Do you maybe have the logs from this? That would help in figuring out what is going wrong.

EDIT: It appears howdy is doing very sketchy things in its PAM implementation, like not catching C++ exceptions at a languge boundary (which is generally undefined behavior), calling setlocale (which changes global state of the calling process) and spawning processes (creates signalling problems).
