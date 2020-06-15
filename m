From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ejabberd: 20.03 -> 20.04
Date: Mon, 15 Jun 2020 15:24:48 +0000
Message-ID: <90462.c644202504@nixpkgs.nixlore.dev>
In-Reply-To: <90462@nixpkgs.nixlore.dev>
References: <90462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90462#issuecomment-644202504
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your feedback and for pointing me to the failing test (for any onlookers, [here is the log of the failing test](https://hydra.nixos.org/build/122152627/nixlog/21)). :-) I had a quick look. The test looks reasonable enough and I cannot really fathom why it should fail.

Perhaps it's just because ejabberd is too slow to create the `.erlang.cookie` file? If so, we should give it some more slack by adding directly after [line 253 of the test](https://github.com/NixOS/nixpkgs/blob/76605b21272f6bcc45a8d90009163c6f899024eb/nixos/tests/xmpp/ejabberd.nix#L253) the following instruction:

    server.sleep(15)

Unfortunately I cannot test this proposal, as I don't have access to any machine on which the flavor of qemu used by the test suite works.
