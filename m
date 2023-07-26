From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [xmrig] `*** buffer overflow detected ***: terminated` on recent NixOS
Date: Wed, 26 Jul 2023 12:42:00 +0000
Message-ID: <245534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245534
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In NixOS after recent nixpkgs updates I'm getting Xmrig error on rx/0 algorithm. However, kawpow with CUDA works fine.
It was working before.
I tried both 6.19.4 and 6.20.0, none worked

### Steps To Reproduce
```nix
systemd.services.xmrig-rx =
  mkXmrig
  {
    pools = [
      {
        enabled = true;
        url = "127.0.0.1:3333";
        user = "huanazhi";
        keepalive = true;
        tls = false;
      }
      {
        enabled = true;
        url = "gulf.moneroocean.stream:10128";
        user = moneroWallet;
        algo = "rx/0";
        pass = "<>";
        keepalive = false; # Mandatory for moneroocean
        tls = false;
      }
    ];
    randomx."1gb-pages" = true;
    cpu.huge-pages = true;
    cpu.yield = false;
    cpu.priority = 4;
  }
  {after = ["p2pool.service"];};
```
### Expected behavior
It should just work.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/17229619/6e6e8d06-b1f6-4888-baf5-f4f4b3fe1b7f)

### Additional context
Trace: https://paste.mozilla.org/aSMka3oZ
`Linux huananzhi 6.1.38 #1-NixOS SMP PREEMPT_DYNAMIC Wed Jul  5 17:27:38 UTC 2023 x86_64 GNU/Linux
NixOS`
Related: https://github.com/xmrig/xmrig/issues/3305

### Notify maintainers
@ratsclub @kim0

### Metadata
I built remotely from flake, no output here

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245534
