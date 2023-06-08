From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv provides no security boundary for bottles
Date: Thu, 08 Jun 2023 09:46:22 +0000
Message-ID: <236590.c1582238715@nixpkgs.nixlore.dev>
In-Reply-To: <236590@nixpkgs.nixlore.dev>
References: <236590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236590#issuecomment-1582238715
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like Firejail drops the privileges to create new userns because you can apparently escape the sandbox that way?

https://github.com/netblue30/firejail/issues/1603#issuecomment-336338268

So yeah, that makes Firejail fundamentally incompatible with FHSEnvs or any other kind of nested namespaces such as Steam.

I don't think there can be anything done about that. Implementing a new userns-based sandboxing solution is far outside the scope of Nixpkgs I think.
