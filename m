From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: list outdated libs in parse-requirements.py
Date: Wed, 03 Feb 2021 14:34:12 +0000
Message-ID: <111760.rc569462689@nixpkgs.nixlore.dev>
In-Reply-To: <111760.patch.dd2dd1f39a4d@nixpkgs.nixlore.dev>
References: <111760@nixpkgs.nixlore.dev> <111760.patch.dd2dd1f39a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111760#discussion_r569462689
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/parse-requirements.py b/pkgs/servers/home-assistant/parse-requirements.py
> @@ -156,8 +165,11 @@ def main() -> None:
>              # Some requirements are specified by url, e.g. https://example.org/foobar#xyz==1.0.0
>              # Therefore, if there's a "#" in the line, only take the part after it
>              req = req[req.find("#") + 1 :]
> -            name = req.split("==")[0]
> +            name, hass_version = req.split("==", maxsplit=1)

```suggestion
            name, required_version = req.split("==", maxsplit=1)
```
