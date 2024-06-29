From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Sat, 29 Jun 2024 18:23:37 +0000
Message-ID: <137168.c2198285785@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-2198285785
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to construct the import graph using the module system's existing options?

Whenever a service needs i.e. postgres, they set `services.postgres.enable = true`. Couldn't we make it so that, initially, the posgres module only exists as a stub `.enable` option which, upon enablement, imports the actual postgres module?  
That would side-step the issue of individual modules needing to explicitly declare dependencies for non-core modules because they already do so via enable options.

Of course such optional modules would have some limitations such that `config` they set is only active when the enable option is true.  
Most service modules we have are already set up like that however (or could trivially be converted) as this is an existing convention in NixOS. All of these would just be made to behave lazily like that at essentially no cost.

That wouldn't be a silver bullet fixing performance issues all at once but it should at least remove an entire category of modules (optional services you don't care about) from the user's module system eval.  
It'd also open a path towards incremental progress by people converting more modules to such "standard" modules (guarded behind an import condition) to gradually improve performance.

A further step that could be done would be to broaden the enablement condition to also include arbitrary options under the module's "namespace" being set. The foo module could be imported when `services.foo != { }` for instance. This would be handy for modules that don't have a typical `.enable` option but are only active when some option is in a non-default config.  
This would again rely on existing conventions (everything under an attr is handled by one module) but I think that's at the very least a good starting point.
