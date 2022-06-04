From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/home-assistant: improve type handling
Date: Sat, 04 Jun 2022 00:42:45 +0000
Message-ID: <176169.rc889425528@nixpkgs.nixlore.dev>
In-Reply-To: <176169.patch.ffd2acc6e6ba@nixpkgs.nixlore.dev>
References: <176169@nixpkgs.nixlore.dev> <176169.patch.ffd2acc6e6ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176169#discussion_r889425528
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -110,8 +111,10 @@ in {
> [...]
>      pattern = re.compile(r"path=(?P<path>[\/a-z0-9-.]+)\/bin\/hass")
>      response = hass.execute("systemctl show -p ExecStart home-assistant.service")[1]
> -    match = pattern.search(response)
> -    package = match.group('path')
> +    if match := pattern.search(response):
> +      package = match.group('path')
> +    else:
> +      sys.exit(1)

How about
```suggestion
    match = pattern.search(response)
    assert match
    package = match.group('path')
```
