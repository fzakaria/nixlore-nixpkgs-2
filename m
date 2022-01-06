From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd: fixes for static Linux GLib
Date: Thu, 06 Jan 2022 14:25:05 +0000
Message-ID: <153615.c1006631264@nixpkgs.nixlore.dev>
In-Reply-To: <153615@nixpkgs.nixlore.dev>
References: <153615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153615#issuecomment-1006631264
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

John Ericson ***@***.***> writes:

> @alyssais `compatSetupHook` is a `nativeBuildInput`, but still getting propagated?

Apologies, that was an error in my commit message.  I've now corrected
it.

There is no netbsd.compatSetupHook.  netbsd.compat is a build input, and
it comes with a setup hook.  It gets propagated, and so the setup hook
comes along with it to every dependent build.
