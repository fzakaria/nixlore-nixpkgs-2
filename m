From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Mon, 02 Jan 2023 04:15:46 +0000
Message-ID: <207061.c1368646004@nixpkgs.nixlore.dev>
In-Reply-To: <207061@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#issuecomment-1368646004
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a similar patch and discussion from https://github.com/NixOS/patchelf/pull/357#issuecomment-1030244165 that started to fold this into the patchelf phase. I'm a fan of the ld.so.cache approach due to the possibility of providing a different cache en-masse, or to mutable locations for testing/debugging!) (but the shrinkwrap also has merits.

Looks like the ldd searching for transitive deps is the main difference. I fear this makes the approach more fragile. What are the pros/cons here?

> When discussing this with pennae, they brought up the idea of embedding an absolute path to the cache in an ELF section, and adjusting the patch to do that. We may want to do this instead; I'd appreciate thoughts on the matter.

This would make it easier to then patch or redirect to a new place later. I can imagine a `patchelf --set-ld-so-cache /some-project/etc/ld.so.cache` or as a more focused alternative to lib.replaceDependency:

```
replaceLibDependency drv {
  drv = drv;
  from = openssl_old;
  to = openssl_new;
}
```
