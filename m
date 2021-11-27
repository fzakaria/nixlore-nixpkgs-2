From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Sat, 27 Nov 2021 20:45:52 +0000
Message-ID: <141240.c980797803@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#issuecomment-980797803
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> If we really need a read-only configuration, we could just use a derivation to build it.
>
> That's a good approach, can we move the current `preStart` script into a derivation?

I tried to implement this this today, and it looks like it might not be workable. Unfortunately, file includes (like `foo:< file:///path/to/value`), are resolved when the configuration is built, not loaded. So it cannot be built from a derivation, since these are sandboxed. This is probably the best way we currently have of handling passwords as well for read-only config (as we don't want them copied into the store), so it probably does need to run in the `preStart` script, with access to the file-system.

> And I would argue that read-only configuration provides no obvious benefits

I disagree on this - knowing that my configuration exactly matches what is declared in the module (and won't change when I redeploy the service) is a big benefit for me.

I can implement this and open a PR against your branch, then we can merge this?
