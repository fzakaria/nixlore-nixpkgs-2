From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A function `rebuildDependencyClosure` that produces an efficient closure for offline rebuilds
Date: Sat, 02 Nov 2024 21:25:28 +0000
Message-ID: <180529.c2453151059@nixpkgs.nixlore.dev>
In-Reply-To: <180529@nixpkgs.nixlore.dev>
References: <180529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180529#issuecomment-2453151059
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm leaning towards implementing this as a function in the language, because this is an operation on "derivable paths", and not an operation an realised paths. By performing this little graph computation in the sandbox, we cause too many inputs to be added, and for them to be realised, which is all unnecessary and slow. Realisation is only needed when this set of "derivable paths" - ie strings with context - are used in the final derivation (e.g. `toplevel`) where they're no different from other derivation inputs.
It could either be a single primop that implements the exact logic described in this issue, or a generic function that exposes derivation `inputDrvs`, outputs, etc (`import "/nix/store/...-foo.drv"` doesn't return references).

As a practical benefit of this approach, it works without fixing Nix's behavior of assuming "DrvDeep" behavior in a few places, which arguably should be done, but will be slow to trickle through. The expression language simply runs on the client, without any need to upgrade the daemon, remote builders, etc. That way it's simple: if you have the builtin, it works; otherwise update your client, which you may even do temporarily without upgrading your system.
A small possible disadvantage is that this primop must eagerly compute all hashes, as the structure of the output (e.g. length of list, or `attrNames`) depends on equality on derivation hash values. However, we don't do async hashing yet, and when we do, the operation in this issue is rare enough, and is likely to be used in a high-level context where blocking this computation on would actually make good use of resources anyway.
