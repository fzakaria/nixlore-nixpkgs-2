From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mailman service complains about webHosts even when serve.enable = false
Date: Mon, 06 Feb 2023 08:48:42 +0000
Message-ID: <214897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214897
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The mailman service, enabled with `services.mailman.enable = true`, throws an assertion error when `services.mailman.serve.enable = false` and `services.mailman.webHosts = []`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable mailman with `services.mailman.enable = true` and `services.mailman.serve.enable = false`
2. Try to build the configuration
3. Get a failed assertion "services.mailman.serve.enable requires there to be at least one entry in services.mailman.webHosts"

### Expected behavior
No failed assertion about `services.mailman.webHosts` being empty if `services.mailman.serve.enable = false`.

I think the following assertion:

```
{ assertion = cfg.webHosts != [];
  message = ''
    services.mailman.serve.enable requires there to be at least one entry
    in services.mailman.webHosts.
  '';
}
```

should be wrapped in a `lib.optionals cfg.serve.enable`.

### Notify maintainers
@lheckemann @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214897
