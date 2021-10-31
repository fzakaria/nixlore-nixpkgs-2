From: "ralfbiedert" <ralfbiedert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: service.cfdyndns fails to apply IP with "Invalid format for X-Auth-Key header"
Date: Sun, 31 Oct 2021 19:39:21 +0000
Message-ID: <144030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144030
X-GitHub-Login: ralfbiedert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I enable the following service on my system:

```nix
  services.cfdyndns = {
    enable = true;
    records = [ "host.domain.com" ];
    email = "me@domain.com";
    apikeyFile = "/etc/nixos/cloudflare/apikey";
  };
```

With a `/etc/nixos/cloudflare/apikey` that looks like so (xxx is actual key):

```
_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

And verifying said key with Cloudflare's recommended command:

```bash
> curl -X GET "https://api.cloudflare.com/client/v4/user/tokens/verify"  -H "Authorization: Bearer _xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" -H "Content-Type:application/json"

{"result":{"id":"xxxxxxx","status":"active"},"success":true,"errors":[],"messages":[{"code":10000,"message":"This API Token is valid and active","type":null}]}
```

And then `nixos-rebuild switch` I get a **Invalid format for X-Auth-Key header** error via systemd:

```
Oct 31 20:25:18 host systemd[1]: Started CloudFlare Dynamic DNS Client.
Oct 31 20:25:19 host cfdyndns-start[249753]: thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: "Request not successful: {\"errors\":[{\"code\":6003,\"error_chain\":[{\"code\":6103,\"message\":\"Invalid format for X-Auth-Key header\"}],\"message\":\"Invalid request headers\"}],\"messages\":[],\"result\":null,\"success\":fa>
Oct 31 20:25:19 host cfdyndns-start[249753]: note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Oct 31 20:25:19 host systemd[1]: cfdyndns.service: Main process exited, code=exited, status=101/n/a
Oct 31 20:25:19 host systemd[1]: cfdyndns.service: Failed with result 'exit-code'.
Oct 31 20:25:19 host systemd[1]: cfdyndns.service: Consumed 12ms CPU time, received 4.6K IP traffic, sent 1.4K IP traffic.
```

### Steps To Reproduce

See above.

### Expected behavior

No errors should be printed and my Cloudflare DNS should be updated.


### Notify maintainers

Sorry I'm new to this, I think @Artturin last committed to the package.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.05.3964.6c0c3014634 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.3964.6c0c3014634"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144030
