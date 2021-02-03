From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: list outdated libs in parse-requirements.py
Date: Wed, 03 Feb 2021 15:14:23 +0000
Message-ID: <111760.rc569495949@nixpkgs.nixlore.dev>
In-Reply-To: <111760.rc569485880@nixpkgs.nixlore.dev>
References: <111760@nixpkgs.nixlore.dev> <111760.rc569485880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111760#discussion_r569495949
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/parse-requirements.py b/pkgs/servers/home-assistant/parse-requirements.py
> @@ -189,6 +201,11 @@ def main() -> None:
>          f.write("  };\n")
>          f.write("}\n")
> 
> +    if outdated:
> +        print("\nOutdated packages:")
> +        for package, version in outdated.items():
> +            print(f" - {package} {version['nixpkgs']} < {version['hass']}")

```
             Outdated dependencies              
┏━━━━━━━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━┳━━━━━━━━━┓
┃ Package             ┃ Current      ┃ Wanted  ┃
┡━━━━━━━━━━━━━━━━━━━━━╇━━━━━━━━━━━━━━╇━━━━━━━━━┩
│ bt_proximity        │ 0.0.20180217 │ 0.2     │
│ brother             │ 0.1.18       │ 0.1.20  │
│ plexapi             │ 4.1.2        │ 4.2.0   │
│ plexauth            │ 0.0.5        │ 0.0.6   │
│ py-cpuinfo          │ 5.0.0        │ 7.0.0   │
│ fixerio             │ 0.1.1        │ 1.0.0a0 │
│ linode-api          │ 4.1.8b1      │ 4.1.9b1 │
│ libsoundtouch       │ 0.4.0        │ 0.8     │
│ python-telegram-bot │ 13.0         │ 13.1    │
│ holidays            │ 0.10.3       │ 0.10.4  │
└─────────────────────┴──────────────┴─────────┘
```
