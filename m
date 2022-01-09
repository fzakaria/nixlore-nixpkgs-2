From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Start decoupling X and graphics support with `videoDrivers`
Date: Sun, 09 Jan 2022 13:47:02 +0000
Message-ID: <153808.c1008301369@nixpkgs.nixlore.dev>
In-Reply-To: <153808@nixpkgs.nixlore.dev>
References: <153808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153808#issuecomment-1008301369
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we know what this CI failure is about? I just eyeballed it so I assume it has issues, but the error looks spurious.

The new module probably needs the following:

```
# uses relatedPackages
meta.buildDocsInSandbox = false;
```

**Edit:** There is actually an error message that explains it:

> Cacheable portion of option doc build failed.
> Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
>
> Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
>
