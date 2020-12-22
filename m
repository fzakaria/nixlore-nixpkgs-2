From: "thelegy" <thelegy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mosquitto module prohibits some configurations
Date: Tue, 22 Dec 2020 00:14:18 +0000
Message-ID: <107355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107355
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The mosquitto module has multiple problems:

1. It changes the mosquitto default `persistence` to true, without documenting it or making it configurable
2. It uses the now deprecated `bind_address` and `port` options
3. Its ssl part is not able to bind to ipv4 and ipv6 simultaniously (workaround: configuring manually via `extraConf`)
4. Its main listener cannot bind to ipv4 and ipv6 simultaniously (workaround: configure it on an unused port and configure another listerner manually via `extraConf`)
5. It does not play well with `per_listener_settings`, as it configures options, that could be specific per listener

Concerning no 1.: This one is open for debate. Personally i find this kind of hidden behaviour to be one of the biggerst downsides of nixos. It is a pitfall for all new users of this module, as mosquitto has the opposite default. Now we are in a bad situation: Either we break expectations for new users by leaving the default as is, or we break expectations of the current users, by changing it and aligning it with the package default.

Concerning no 2.: This alone means, that a good part of the module needs to be redone, wich is a very good time to also address no. 3 and no. 4, as these all have to do with the listener configuration.

Concerning no 5.: This one also is a big one. The `per_listener_settings` option changes the semantics of a lot of options of mosquitto. The easiest solution to this is simply avoiding the topic by not lifting any of the mosqitto options in question to the nixos module and solely relying on the `extraConfig` option in nixos. This is probably the best solution for most of the options but does not allow for any higlevel configuration of these options (like done with `services.mosquitto.checkPasswords`).

**My proposed solution**
1. Remove `services.mosquitto.host`
2. Remove `services.mosquitto.port`
3. Remove `services.mosquitto.ssl`
4. Remove `services.mosquitto.allowAnonymous`
5. Remove `services.mosquitto.checkPasswords`
6. Add a `services.mosquitto.listeners` option with type `list of submodules`
7. Add a `services.mosquitto.listeners.*.host` option with type `null or string` with default null
8. Add a `services.mosquitto.listeners.*.port` option with type `unsingned integer` with default `1883`
9. Add a `services.mosquitto.listeners.*.extraConfig` option with type `strings concatenated with "\n"` with default `""`
10. Remove `persistence true` from the generated configuration

With this aproach we can maintain a secure and less open default, simply by reacting on if the `services.mosquitto.listeners` is an empty list. Also the listeners can be configured more freely because of the `services.mosquitto.listeners.*.extraConfig`.

The biggest problem i see with this is the `password_file` option. At the moment it is generated whenever the `services.mosquitto.checkPasswords` option is set. The problem with that is, that the  `per_listener_settings` options changes the semantics of a lot of mosquitto options including the `password_file` option. When someone enables `per_listener_settings`, it is no longer sufficient to have a single `services.mosquitto.checkPasswords` option, but you would need one option per listener to be able to describe the same data, that you can natively describe in the config file. Indeed that would also not be enough either, because all `password_file` options for the different listeners could point to different files.

I would love to see a solution, that allows these kind of setups and also does not leave any nixos options, that simply do not work any longer, when you enable `per_listener_settings`. Maybe lifting `per_listener_settings` to a nixos option and then asserting the heck out of it could work, but it simply feels not right. Also removing the generation of password files seems like a compomise to me. I am actually quite uncertain on what to do here.

Please join the discussion on any of the above topics and help me clarify where we are heading. I would simply implement it, if all points would be cristal clear to me, but they aren't (yet).

**Notify maintainers**
@bjornfor
@Cornu
@felschr
@richardlarocque

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nixos/modules/services/networking/mosquitto.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107355
