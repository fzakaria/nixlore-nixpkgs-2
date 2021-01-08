From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcap 2.27 -> 2.44: breaks security wrapper for cap_dac_override
Date: Fri, 08 Jan 2021 16:23:56 +0000
Message-ID: <108228.c756850831@nixpkgs.nixlore.dev>
In-Reply-To: <108228@nixpkgs.nixlore.dev>
References: <108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108228#issuecomment-756850831
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem with `libcap` version `2.44`.

**Step to reproduce**
Add to configuration:
```
    security.wrappers.cat = {
      source = "${pkgs.coreutils}/bin/cat";
      capabilities = "cap_dac_override=ep";
    };
```
and running from user:
```
cat /proc/slabinfo
```
In version 20.09 correct work, in master - bad work - `Permission denied`.
