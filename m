From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packagekit service crashes in nixos-22.05
Date: Sat, 18 Jun 2022 18:19:04 +0000
Message-ID: <178163.c1159531368@nixpkgs.nixlore.dev>
In-Reply-To: <178163@nixpkgs.nixlore.dev>
References: <178163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178163#issuecomment-1159531368
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more debug info:
```
(gdb) up
#12 nix_get_updates_thread (job=0x57c470, params=<optimized out>, p=<optimized out>) at ../backends/nix/pk-backend-nix.cc:703
703                     auto cursor = *attrOrSuggestions;
(gdb) l -10
688     {
689             auto profile = nix_get_user_profile (job);
690
691             std::optional<nix::PathSet> oldAllowedPaths = priv->state->allowedPaths;
692             priv->state->allowedPaths = std::nullopt;
693
694             nix::DrvInfos installedElems = nix::queryInstalled (*priv->state, profile);
695
696             priv->state->allowedPaths = oldAllowedPaths;
697
(gdb) l
698             int progress = 0;
699             for (auto & i : installedElems) {
700                     pk_backend_job_set_percentage (job, 100 * progress++ / installedElems.size());
701
702                     auto attrOrSuggestions = nix_get_attr_or_suggestions (*priv->state, priv->defaultFlake, "legacyPackages." + nix::settings.thisSystem.get () + "." + i.attrPath);
703                     auto cursor = *attrOrSuggestions;
704                     if (attrOrSuggestions && cursor->isDerivation ()) {
705                             auto drv = nix::getDerivation (*priv->state, cursor->forceValue(), false);
706                             if (drv && drv->queryDrvPath () != i.queryDrvPath ()) {
707                                     nix::DrvName name (drv->queryName ());
(gdb) p i
$4 = (nix::DrvInfo &) @0x7fffd9f82dd0: {state = 0x515ca0, name = "htop-2.2.0", system = "", 
  drvPath = std::optional<std::optional<nix::StorePath>> [no contained value], 
  outPath = std::optional<nix::StorePath> [no contained value], outputName = "", outputs = std::map with 0 elements, failed = false, 
  attrs = 0x7fffd9f81f00, meta = 0x0, attrPath = "0"}
(gdb)
```
