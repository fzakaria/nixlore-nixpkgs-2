From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: Service starts up before network; and doesn't shutdown properly
Date: Tue, 07 Dec 2021 13:22:46 +0000
Message-ID: <103158.c987921819@nixpkgs.nixlore.dev>
In-Reply-To: <103158@nixpkgs.nixlore.dev>
References: <103158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103158#issuecomment-987921819
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran into the "shutdown blocked on containerd-shim" message by way of forgetting about containers I'd previously run.

I ran into it by having a server I intended to reboot get stuck, waiting for containerd-shim forever. It did not time out. This happened after the network had been torn down, so there was no way to fix it until I got back from vacation. RIP all my planning.

Destroying containers prior to shutdown isn't a good fix. The user might forget, or -- quite possibly -- might still want those containers to exist after the reboot.

This arguably is indeed a bug in the docker service, but also in however reboots are configured. Nothing should be able to block a reboot indefinitely.
