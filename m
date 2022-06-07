From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: fix missing pyserial dependency
Date: Tue, 07 Jun 2022 07:57:11 +0000
Message-ID: <176604.rc890885945@nixpkgs.nixlore.dev>
In-Reply-To: <176604.patch.cf594d1f6e2d@nixpkgs.nixlore.dev>
References: <176604@nixpkgs.nixlore.dev> <176604.patch.cf594d1f6e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176604#discussion_r890885945
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -116,6 +117,15 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    "jinja2"
> +    "jsonpatch"
> +    "jsonschema"
> +    "netifaces"
> +    "oauthlib"
> +    "yaml"
> +    "requests"
> +    "serial"

Most module are already executing `pythonImportsCheck` on their own (e.g., https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/netifaces/default.nix#L17).

```suggestion
```
