From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Sun, 07 Jun 2020 07:33:38 +0000
Message-ID: <89178.c640170983@nixpkgs.nixlore.dev>
In-Reply-To: <89178@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#issuecomment-640170983
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peti Do you agree with my explanation?

I don't know, honestly. I understand that presenting a TLS certificate for the client might brake attempts to deliver outgoing messages to other servers that are broken, i.e. can't deal with the fact that the client is trying to authenticate itself. I'm sure such servers exist and if you want to maximize your own servers interoperability with the rest of the Internet, then having no client-side certificate configured is probably a good idea.

On the other hand, the notion that we *could* authenticate ourselves with strong cryptography but *won't* because some 0.001% of potential SMTP peers *might* not accept our incoming connection feels conceptually wrong. There's good reason to push strong cryptography as much as possible. We shouldn't disable that feature because some servers are broken, we should rather push to fix those servers.

Anyhow, I don't feel strongly about this issue. I'll just enable client TLS certificates on my server explicity if it should come to pass.
