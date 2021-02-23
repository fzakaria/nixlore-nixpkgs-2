From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set a proper default value for `services.resolved.fallbackDns`
Date: Tue, 23 Feb 2021 13:16:12 +0000
Message-ID: <114114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114114
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`services.resolved.fallbackDns` is empty as a default value, and has the description of:
>A list of IPv4 and IPv6 addresses to use as the fallback DNS servers. If this option is empty, a compiled-in list of DNS servers is used instead.

The "compiled-in list" seems to be:
```
1.1.1.1 8.8.8.8 1.0.0.1 8.8.4.4
2606:4700:4700::1111 2001:4860:4860::8888
2606:4700:4700::1001 2001:4860:4860::8844
```

This means that if somebody wanted to intentionally set the list to an empty value, the person will need to try some workarounds.

## Proposed solution
Just set the compiled value as the default value, and stop relying on the compiled-in list.

---
This affects `20.03`, `20.09`, and `unstable` versions of at least `21.05pre271444.9816b99e71c`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114114
