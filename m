From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS modules: Add mkSuperOptionAlias and mkForEachSubModule.
Date: Sun, 02 Jan 2022 19:02:54 +0000
Message-ID: <152785.c1003760342@nixpkgs.nixlore.dev>
In-Reply-To: <152785@nixpkgs.nixlore.dev>
References: <152785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152785#issuecomment-1003760342
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about `exportOptionsUnderConfig`. It doesn't seem right, to return options there.

I agree, the problem is that I wanted to avoid have 2 evaluations of the submodules, one for getting the `config`, and one for getting the `options` set.

The `exportOptionsUnderConfig` flag is a hack in the sense that it does not fit nicely.
Maybe we should find a way to extract the `options` set of each submodule instance as part of the value computation, and make it bubble up the value computation of any wrapping type, such that we can expose the list of options set instances on the options of the super module. While removing it from the `config` value, exposed as the returned value of the submodule.

Thus, not polluting the configuration, not requiring the `exportOptionsUnderConfig` flag, while keeping the same usage.

I think this is doable. This will require some extra logic around the merge functions.
I will try to do it ...

> [...] but I don't like that the module author has to deal with a new "definition set" type that can only be used in one way anyway.

What do you mean? The new `mkForEachSubModule` is made to explicitly handle values which are set in a submodule, as well as avoiding the lack of idempotent guarantee on the `merge` / `apply` functions.

> In another design, we could make "supermodules" an integrated feature that seems to fully capture the use case. From a module author perspective, it could look like:
> 
> `acme.nix`
> 
> ```nix
> {
>   options.security.acme.certs = mkOption {
>     type = attrsOf (submodule ({ config, name, ... }: {
>       options.webroot = .....;
>       super = { # supermodules section. Fixed field like `options`, attrset of configs
>         system = { # config to apply at the system level
>           services.systemd.services."acme-${name}" = {
>             # ...
>           };
>         };
>       };
>     }));
>   };
> }
> ```
> 
> `nixos.nix`/`nix-darwin.nix`
> 
> ```nix
> {
>   applySupermodules = "system"; # applies all `super.system` supermodules.
>   options = .....;
>   config = .....;
> }
> ```

(From what I understand) doing so implies that resolving the set of configurations for the `system` attribute set would lookup every submodule which exists, and seek for `super.system` inside these submodule. This sounds highly confusing to me:

 1. The `system` might itself have submodules, should they be allowed to participate in the merging part? If a submodule wants to setup a web service, should we state `applySupermodules = "services";`?
 2.  A single module might allow any unrelated submodule to participate in the system configuration.
 3. There is no option definition which explicit the relation. Having implicit relations sounds more dangerous, from my point of view, than having explicit declarations and definitions.

> [...] One way to achieve this is by requiring the module author to specify which options can be set via supermodules, as you've shown in your example (`config.aggregate = /*...*/`). This gets the job done, but it would be nicer if the module author didn't have to specify this. We could take this information from the `imports` graph, paired with some logic that can also be used for `imports` hermeticity checking, which was identified to be useful for [NixOS/rfcs#78](https://github.com/NixOS/rfcs/pull/78).

My understanding between what you suggest and the current patch is that the current patch is making everything explicit, at the cost of having 10's of options to export within submodules, and to alias in supermodules.

While your approach is to take an holistic approach to cover an attribute set of options, and alias these implicitly between submodules and supermodules.

I think the implicit  / holistic approach to be dangerous and a huge performance hazard. Dangerous as a submodule which was not meant to participate can be taken into account, and a performance hazard as all options declarations would have to be scanned to filter all submodules which might provide extra definitions. This holistic approach will also skip `mkIf` properties, such as `enable` flags.

> So this PR seems to provide an intermediate solution for part of the problem that will not be part of the final solution, unless I'm wrong about the feasibility of the design I've written about here.

Well, ... I do not think many options would have to be aliased, and if this is the case, maybe we can come-up with a short notation for it, similar to `mkRenamedOptionModule`. And if this short notation is too much of a burden as well, then we can think of aliasing set of options too.

I do not think that adding these short notation should block this change, nor that it would be too hard to add these notations in follow-up changes, if needed.
