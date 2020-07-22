From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: 2.9.2 -> 3.0
Date: Wed, 22 Jul 2020 14:02:26 +0000
Message-ID: <93565.c662471569@nixpkgs.nixlore.dev>
In-Reply-To: <93565@nixpkgs.nixlore.dev>
References: <93565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93565#issuecomment-662471569
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preliminary results look ok: `2/1633/3741 built (109 failed)`

Only one build is failing due to cryptography and was already failing before:
```
cannot build derivation '/nix/store/hqzk7jcb1lw0m3rwa7lczcidrcr516pv-python3.7-altair-4.1.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/y2sxsx0d523z746yi9ralxc6s238n38y-python3.7-hass-nabucasa-0.34.6.drv' failed with exit code 1; last 10 log lines:
  /build/source/dist /build/source
  Processing ./hass_nabucasa-0.34.6-py3-none-any.whl
  Requirement already satisfied: snitun==0.20 in /nix/store/isigg4afay72dhdpb09nvkskg0adr9s4-python3.7-snitun-0.20/lib/python3.7/site-packages (from hass-nabucasa==0.34.6) (0.20)
  Requirement already satisfied: pytz>=2019.3 in /nix/store/6rn7hm563c069iz42jbal280yxm6p90i-python3.7-pytz-2020.1/lib/python3.7/site-packages (from hass-nabucasa==0.34.6) (2020.1)
  Requirement already satisfied: acme in /nix/store/vf82vnbhlvch27mkvbpq9jwbch300r1v-python3.7-acme-1.6.0/lib/python3.7/site-packages (from hass-nabucasa==0.34.6) (1.6.0)
  Requirement already satisfied: atomicwrites==1.4.0 in /nix/store/78jqz31f89r4rj4lc5qz66wrg84zdj2d-python3.7-atomicwrites-1.4.0/lib/python3.7/site-packages (from hass-nabucasa==0.34.6) (1.4.0)
  Requirement already satisfied: aiohttp~=3.6.1 in /nix/store/ncm6hz810zgayphnmajh83f74p65y4vk-python3.7-aiohttp-3.6.2/lib/python3.7/site-packages (from hass-nabucasa==0.34.6) (3.6.2)
  Requirement already satisfied: attrs~=19.3.0 in /nix/store/4hw563pg77nq7lfysqyk124y5a7ld4sf-python3.7-attrs-19.3.0/lib/python3.7/site-packages (from hass-nabucasa==0.34.6) (19.3.0)
  ERROR: Could not find a version that satisfies the requirement cryptography~=2.8 (from hass-nabucasa==0.34.6) (from versions: none)
  ERROR: No matching distribution found for cryptography~=2.8 (from hass-nabucasa==0.34.6)
```

Bumping the major version should most likely be fine then.

**Update:** Will cancel `nixpkgs-review` now at `[2/3213/3635 built (188 failed)` (still no failures related to this PR).
