From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: Allow specifying custom config file
Date: Fri, 11 Mar 2022 10:21:27 +0000
Message-ID: <163658.rc824578498@nixpkgs.nixlore.dev>
In-Reply-To: <163658.patch.799bda94db01@nixpkgs.nixlore.dev>
References: <163658@nixpkgs.nixlore.dev> <163658.patch.799bda94db01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163658#discussion_r824578498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -45,6 +51,17 @@ in
>              '';
>            };
> 
> +          configFile = mkOption {
> +            type = nullOr path;
> +            default = null;
> +            description = ''
> +              Kea Control Agent configuration as a path, see <link xlink:href="https://kea.readthedocs.io/en/kea-${package.version}/arm/agent.html"/>.

I like having these links in the description, but referencing `package.version` means we need to disable the manual sandboxing.

```
  meta.buildDocsInSandbox = false;
```
