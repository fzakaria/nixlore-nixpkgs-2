From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: list outdated libs in parse-requirements.py
Date: Wed, 03 Feb 2021 15:26:32 +0000
Message-ID: <111760.rc569505884@nixpkgs.nixlore.dev>
In-Reply-To: <111760.rc569485880@nixpkgs.nixlore.dev>
References: <111760@nixpkgs.nixlore.dev> <111760.rc569485880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111760#discussion_r569505884
X-GitHub-Login: Mic92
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

fancy.
