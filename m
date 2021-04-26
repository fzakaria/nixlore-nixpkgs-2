From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IntelliJ IDEA Ultimate 2021.1 crashes on startup
Date: Mon, 26 Apr 2021 15:24:14 +0000
Message-ID: <119618.c826927968@nixpkgs.nixlore.dev>
In-Reply-To: <119618@nixpkgs.nixlore.dev>
References: <119618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119618#issuecomment-826927968
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hey everyone,
> sorry I was out essentially all last week, however whatever work you all did took care of it. I'm on
> 
> ```
> » nix-shell -p nix-info --run "nix-info -m"
>  - system: `"x86_64-linux"`
>  - host os: `Linux 5.10.29, NixOS, 21.05pre284548.1fe6ed37fd9 (Okapi)`
>  - multi-user?: `yes`
>  - sandbox: `yes`
>  - version: `nix-env (Nix) 2.3.10`
>  - channels(chris.pickard): `"home-manager"`
>  - channels(root): `"nixos-21.05pre284548.1fe6ed37fd9"`
>  - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
> ```
> 
> and it is working again.
> 
> @Tchekda: Are you still having the same issue? if it's fixed feel free to close this issue

Hi @chrispickard, i'm still having this issue sadly....
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 20.09.3857.b2a189a8618 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(tchekda): `"home-manager-20.09, unstable-21.05pre282015.a73020b2a15"`
 - channels(root): `"nixos-20.09.3857.b2a189a8618, home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

But i found something interesting in the `backend.log` : 
```
It was not possible to find any compatible framework version                                                                                                               │
The framework 'Microsoft.NETCore.App', version '5.0.0' was not found.                                                                                                      │
  - The following frameworks were found:                                                                                                                                   │
      3.1.8 at [/nix/store/rynf6g7xhx9i0v9i3jiakx7s33gnzbz4-dotnet-sdk-3.1.402/shared/Microsoft.NETCore.App]                                                               │
                                                                                                                                                                           │
You can resolve the problem by installing the specified framework and/or SDK.                                                                                              │
                                                                                                                                                                           │
The specified framework can be found at:                                                                                                                                   │
  - https://aka.ms/dotnet-core-applaunch?framework=Microsoft.NETCore.App&framework_version=5.0.0&arch=x64&rid=nixos.20.09.3857.b2a189a8618-x64
 ```
I tried installing `dotnetCorePackages.net_5_0` but still the same error
