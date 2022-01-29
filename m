From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Sat, 29 Jan 2022 11:11:39 +0000
Message-ID: <156858.c1024890906@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1024890906
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that make sense from your POV?

Not not at all tbh. Either you're deliberately ignoring facts or I must somehow be speaking a foreign language or something like that.

> because systemd seems to handle missing polkit at runtime just fine.

We have multiple tests that prove this wrong. This should be considered a systemd bug (unless it's due to our patches, configuration, etc.) but that doesn't automatically make it go away. Someone has to investigate it and report it to upstream.

I haven't spend much time on this but the results I posted earlier should be reproducible and clearly prove that systemd doesn't always handle missing Polkit fine at runtime (something in the logind code must be wrong - it shouldn't be too difficult to investigate that but it'll probably require a bit of extra time).

> I recognize that polkit is useful in setups with interactive usage, especially desktop systems, which is why I added a polkit enabler to sway in 09798ce (#156858).

In case that wasn't clear from my previous comments: I don't rally want Polkit on my system (although disabling it can also make security worse because applications like systemd then have to implement some/more of the privilege escalation on their own) and I shouldn't need it (in theory). So I'd welcome this change but that isn't what my comments were about (I just want to clearly state here that I'm not against disabling Polkit). Sway does **not** require Polkit. Wayland does **not** require Polkit.

> If it doesn't come through sway, then it comes via cups or networkmanager.

No. The VM test enables neither of them. The output clearly indicates that systemd/logind is the issue and not something else.
Based on the VM test we currently have the following facts that should be reproducible without any issues:
- `services.polkit.enable = true;` -> Everything works as it used to
- `services.polkit.enable = false;` -> The behaviour of systemd/logind changes and prevents gaining privileged access upon login on a virtual terminal (tty).
- `services.polkit.enable = false;` **AND** systemd compiled without Polkit support -> The tests succeed as before. So why would it suddenly work again if the issue doesn't come from systemd/logind.

You can now either accept those facts and investigate accordingly or you can ignore them and this whole discussion will become pointless (and in that case I'll also refrain from responding as it simply makes no sense at that point).

**Edit:** I took a very brief look into the systemd source-code out of curiosity. The following looks like the relevant bit (the name `chvt` seems misleading as it's also used by the methods to activate a session):
```
src/login/logind-polkit.c:int check_polkit_chvt(sd_bus_message *message, Manager *manager, sd_bus_error *error) {
src/login/logind-polkit.c:#if ENABLE_POLKIT
src/login/logind-polkit.c:        return bus_verify_polkit_async(
src/login/logind-polkit.c-                        message,
src/login/logind-polkit.c-                        CAP_SYS_ADMIN,
src/login/logind-polkit.c-                        "org.freedesktop.login1.chvt",
src/login/logind-polkit.c-                        NULL,
src/login/logind-polkit.c-                        false,
src/login/logind-polkit.c-                        UID_INVALID,
src/login/logind-polkit.c:                        &manager->polkit_registry,
src/login/logind-polkit.c-                        error);
src/login/logind-polkit.c-#else
src/login/logind-polkit.c:        /* Allow chvt when polkit is not present. This allows a service to start a graphical session as a
src/login/logind-polkit.c:         * non-root user when polkit is not compiled in, more closely matching the default polkit policy */
src/login/logind-polkit.c-        return 1;
src/login/logind-polkit.c-#endif
src/login/logind-polkit.c-}
```
