From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: add certbot.withPlugins
Date: Sat, 11 Jul 2020 10:30:07 +0000
Message-ID: <92786.rc453181341@nixpkgs.nixlore.dev>
In-Reply-To: <92786.rc452178112@nixpkgs.nixlore.dev>
References: <92786@nixpkgs.nixlore.dev> <92786.rc452178112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92786#discussion_r453181341
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -38,6 +40,25 @@ buildPythonApplication rec {
>  
>    checkInputs = [ pytest_xdist pytest dateutil ];
>  
> +  # certbot.withPlugins has a similar calling convention as python*.withPackages
> +  # it gets invoked with a lambda, and invokes that lambda with the python package set matching certbot's:
> +  # certbot.withPlugins (cp: [ cp.certbot-dns-foo ])
> +  passthru.withPlugins = f: let

Hmm, that's somewhat unintuitive:

> The `buildPythonApplication` function is practically the same as
`buildPythonPackage`. The main purpose of this function is to build a Python
package where one is interested only in the executables, and not importable
modules.

That's exactly my usecase. Still, I now need to use `buildPythonPackage`, just because I want to make some more `PYTHONPATH`'s available to the entrypoint? And then I still need to wrap this to an intermediate, because I don't want to expose the `python` binary etc.

That sounds more like a workaround than a preferred solution. What about something like

```
(certbot.overridePythonAttrs ( old: {
  propagatedBuildInputs = old.propagatedBuildInputs or [] ++ plugins;
}))
```

… and exposing something like this in certbot's passthru function?
