From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Collabora Online Development Edition & Nextcloud support
Date: Sun, 13 Oct 2024 17:32:12 +0000
Message-ID: <218878.c2409060794@nixpkgs.nixlore.dev>
In-Reply-To: <218878@nixpkgs.nixlore.dev>
References: <218878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218878#issuecomment-2409060794
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually use the CODE appimage, which I assume will be similar to the merged PR: https://gist.github.com/jsimonetti/d3a006b399b3e6f681cad5d694812f98

This is it!!! Thank you for your config!!!!
After days of testing, I finally use this config to make the reverse proxy working! The double NAT in my setup is not the actual problem because I already setup the split DNS.

The actual problem is, [the official guide of collabora online nginx reverse proxy setup did NOT work well with NixOS!](https://sdk.collaboraonline.com/docs/installation/Proxy_settings.html#reverse-proxy-settings-in-nginx-config-ssl-termination)
I think the problem is related to the order of locations block in the nginx.conf:

After directly applying the official nginx reverse proxy setting (SSL termination) into NixOS, after a `nixos-rebuild` and I found that the locations block in the actual nginx.conf in nix store is no longer in the original order, and the `location ~ ^/(c|l)ool { ... }` block is now above `location ~ ^/cool/(.*)/ws$ { ... }`.
I can see in the log that the actually websocket `wss://` is ending with `/ws$` and starting with `/cool`. I think it also matches `location ~ ^/(c|l)ool { ... }` and go into this block instead of `location ~ ^/cool/(.*)/ws$ { ... }` block because of the locations block order in nginx.conf (not sure).
The websocket proxy related settings in the `location ~ ^/(c|l)ool { ... }` block have not be applied, soI think it is probably the reason of `400 bad request` and reverse proxy failed.

In your config, the websocket proxy related settings are also applied in the `location ~ ^/(c|l)ool { ... }` block, so this config works.

EDIT: Tested solely to use the `services.nginx.virtualHosts.<name>.extraConfig` option to keep all the locations block in the right order in the final nginx.conf, and it worked, no need to add websocket proxy related settings into  `location ~ ^/(c|l)ool { ... }`.

Hope this help for someone who encounter the same problem.
