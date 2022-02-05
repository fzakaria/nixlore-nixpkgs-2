From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab-runner module re-registers too often.
Date: Sat, 05 Feb 2022 21:48:55 +0000
Message-ID: <158284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158284
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Right now gitlab-runner registers itself with a hash of the config used in the name, if the config changes the name changes causing a re-registration.

This is problematic because you can configure a registered runner to be used across multiple projects, however a fresh registration will only appear in one project or group.

### Steps To Reproduce

1. Change a setting such as `services.gitlab-runner.services.yourservice.environmentVariables`.
2. Update your configuration.
3. Notice that the runner re-registers.

### Expected behavior
The runner starts using the new configuration with the same registration.

### Additional context

It appears that the current design is based on https://gitlab.com/arianvp/nixos-gitlab-runner/-/blob/9126927c701aa399bd1734e7e5230c3a0010c1b7/README.md by @arianvp. I have to admit, the whole document is perplexing to me but maybe I haven't run enough runners to understand.

> The current gitlab-runner module in NixOS is severely broken, as it modifies the config.toml file, which is not a configuration file, but the file that gitlab-ci uses to store internal state, and thus is modified heavily by the gitlab-runner daemon.

This seems to be the core argument of the file, but I have not found this to be true. In my history of running a (simple local docker) runner this file has not been modified. The only modification I have seen is during the initial setup. In fact a quick look at the source [shows that saveConfig is only called in service (install and configure a service), register, unregister and verify](https://sourcegraph.com/search?q=context:global+repo:%5Egitlab%5C.com/gitlab-org/gitlab-runner%24%4075b51c1+saveConfig&patternType=literal). So it is only used by setup which should be managed by NixOS, making me think that this premise is flawed. 

> By delegating this task to the gitlab-runner register command...

This does make writing the config file slightly easier, but it also seems to prevent updating the config without re-registering which seems to be a terrible tradeoff.

> and we get automatic declarative registration and de-registration of runners.

I'm not sure I understand this. [Looking at the code the registration and de-registration are manual in the setup script.](https://github.com/NixOS/nixpkgs/blob/554d2d8aa25b6e583575459c297ec23750adb6cb/nixos/modules/services/continuous-integration/gitlab-runner.nix#L30-L39) or maybe this part of the file wasn't integrated.

---

If I were writing the module from scratch it would look very different. I would appreciate if we can discuss the flaws and benefits of this system.

1. Generate a config file from the settings. In theory we could probably just provide an `extraConfig` option and serialize it to TOML. However it probably makes sense to retain support for the existing settings passed manually in the module.
2. Use a separate "registration config file" which is just used for the register commands.
3. Check, add and remove registrations much like today. However just use `${name}_${hostname}`. **No config hash**.
4. To start the runner pull the `token` values out of the "registration config file" and merge them into the generated config file.

Pros:
1. We don't rely on any default settings, we have full control over the config file.
2. Updating the config doesn't require re-registration (unless you add or remove services of course).
3. No config hash in the name.
4. Ability for setting any value in the config file in a way that is understandable to the rest of the NixOS config (`services.gitlab-runner.services.yourservice.extraConfig.runners.docker.tls_verify = true` vs `services.gitlab-runner.services.yourservice.registrationFlags = ["--docker-tlsverify=true"]`)

Cons:
1. We are assuming that:
    - The `token` is the only important output of registration.
    - That `token` never changes (for example it isn't rotated). However rotating tokens could be handled with only slightly more complexity.
2. Re-registration also wipes out manual edits to Active, Protected, Max Timeout and Tags settings which has the effect of enforcing the NixOS configured values.
    - Ideally for existing registrations they would be updated to reflect the current values, however there appears to be no built-in gitlab-runner command for this, so this would need to be done via the API directly.
    - On the other hand some people may prefer to configure things such as "Active" in GitLab for the easy of temporarily pausing/resuming runners.
3. It becomes hard to support the currently provided `registrationFlags` which is currently used to pass runner service configuration. It would probably need to be removed. 

### Notify maintainers
@misuzu @bachp @zimbatm @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158284
