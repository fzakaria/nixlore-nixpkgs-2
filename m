From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nearly all services assume coreutils is present / systemd-confinement doesn't
Date: Wed, 03 Feb 2021 19:27:27 +0000
Message-ID: <111723.c772760610@nixpkgs.nixlore.dev>
In-Reply-To: <111723@nixpkgs.nixlore.dev>
References: <111723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111723#issuecomment-772760610
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> systemd.services.grafana = {
>   confinement.enable = true;
>   serviceConfig.BindPaths = ["/var/lib/grafana"];
> };
> ```

Btw. you can also use `StateDirectory`:

```
systemd.services.grafana = {
  confinement.enable = true;
  serviceConfig.StateDirectory = "grafana";
};
```

> I guess my question boils down to this: Should users wanting to enable confinement themselves be expected to look at the unit file and add dependencies from the above list manually, risking breakage if a service is updated to use a listed dependency, should they when in doubt just enable fullUnit (contradicting the docs) or should services directly reference packages from this list so they'll be included in the Exec closures?

This is something I [pointed out](https://github.com/NixOS/nixpkgs/pull/57519#issuecomment-472865083) in the initial pull request, which is why the documentation has the [following note](https://search.nixos.org/options?channel=20.09&show=systemd.services.%3Cname%3E.confinement.packages&from=0&size=50&sort=relevance&query=systemd.services.%3Cname%3E.confinement.packages):

> The store paths listed in `path` are **not** included in the closure as well as paths from other options except those listed above.

So yes, this is deliberate and the services either need to directly reference `${pkgs.coreutils}` or have `coreutils` in `confinement.packages`.

In theory, we could also add `path` to `confinement.packages` by default, but it would only add to the options needed in order to have the most strict level of confinement. For example right now if you want it to be a strict as possible you need to set `mode = "chroot-only"` and `binSh = null`. Including `path` by default would add another `mkForce` on `confinement.packages`.

Of course, this is how *I* usually approach sandboxing services, which not only involves `confinement` but also other things such as `SystemCallFilter`, `PrivateNetwork`, etc... and I go from the most restrictive configuration to "just enough things allowed so the application works". I also tend to sometimes go through a few hoops to make sure the application in question uses the full store path rather than rely on `PATH` or ugly wrappers, but of course YMMV.

If people commonly expect that `path` is included in `confinement.packages` we *could* change the default, but given that it will be painful in terms of backwards-compatibility (eg. existing services using the module silently get new store paths in the `chroot`) I'd rather see *very* convincing arguments why this would be a good default.
