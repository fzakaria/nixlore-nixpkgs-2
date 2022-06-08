From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: fix missing pyserial dependency
Date: Wed, 08 Jun 2022 07:43:47 +0000
Message-ID: <176604.rc892026863@nixpkgs.nixlore.dev>
In-Reply-To: <176604.rc890885945@nixpkgs.nixlore.dev>
References: <176604@nixpkgs.nixlore.dev> <176604.rc890885945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176604#discussion_r892026863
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

`pythonImportsCheck` is only an additional safe-guard. If there are unit tests available then it would already be covered. However `pythonImportsCheck` is cheap and primarily for modules but it works for Python applications too.

For Python application sometimes checking if the tool run can be helpful to catch missing/new/changed dependencies. E.g., something like: 

```nix
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/cloud-init --version | grep "v${version}"
    runHook postInstallCheck
  '';
```
