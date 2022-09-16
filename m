From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grafana: provision data in YAML
Date: Fri, 16 Sep 2022 09:00:18 +0000
Message-ID: <191464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191464
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Grafana has a feature called [provisioning](https://grafana.com/docs/grafana/latest/administration/provisioning/), which lets an administrator specify Grafana data declaratively. It is immensely useful, however, we implement it by hand, writing a ton of options by hand (pretty much all of `services.grafana.provision.dashboards.*`, for example). This has a number of drawbacks.

### Drawbacks

1. We end up duplicating effort, having to write NixOS module options for every option in original YAML, while we could just use the original YAML from the get-go.
2. We have to continiously track the upstream to add new options. Failure to do so leads to subpar experience on NixOS due to missing options. For example, we don't implement a `disableDeletion` option for dashboard provisioning as of now, which is genuinely useful.
3. Writing modules where we could just use YAML leads to inflated line counts and option counts, which just overcomplicates things needlessly.
4. It's bad for system administrators who want to migrate to NixOS: instead of directly importing YAML configs, they'd have to rewrite a lot of stuff in a new DSL, which is time-consuming.

### Discussion

There are some arguments for keeping things as they are, though. Using modules lets us do Nix-side validation and Nix-side documentation. Also, it allows us to implement custom logic.
Ultimately, I think those advantages are not worth it, as we'd have to essentially duplicate upstream validation and upstream documentation for no good reason. Also, it's not like using YAML doesn't let us implement custom logic: we could use `builtins.fromJSON` to parse the YAML to get a valid Nix struct, which we then would do logic on. It is by no means a perfect solution, as that would take more compute and lead to writing complicated functions to implement the same logic, but in a lot of cases (such as Grafana), we don't even use any complicated logic to begin with.
Having custom logic isn't useless, though, so I could easily see giving users a choice.

### Details

We could implement it like this:
```nix
options.services.grafana.provision.dashboards = mkOption {
  type = with types; oneOf [ path (listOf attrsOf anything) ];
  description = mkDoc "Path to YAML or Nix implementation of YAML according to Grafana docs";
};

config = {
  let 
    provisionedDashboards = if (typeOf cfg.provision.dashboards == "path) then builtins.readFile cfg.provision.dashboards else builtins.fromJson cfg.provision.dashboards;
  in
    ...
};
```
This implementation allows us to completely sidestep the problem of invalidating all of the configurations that currently use the module system we have in place (mostly), while also allowing us to use YAML configuration files instead. 

## Extra notes

This is not directly addressed by #144575, since Grafana module doesn't have an `extraConfig`. It is a similar problem, though.
Also, this might warrant an RFC, since we have a number of modules that are in the same situation. YAML is pretty much a standard configuration format nowadays, it would be better to support is as a first-class citizen to ease the transition to NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191464
