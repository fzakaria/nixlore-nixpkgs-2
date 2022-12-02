From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Fri, 02 Dec 2022 20:30:30 +0000
Message-ID: <202265.rc1038509110@nixpkgs.nixlore.dev>
In-Reply-To: <202265.patch.0e598024620a@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev> <202265.patch.0e598024620a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#discussion_r1038509110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
> @@ -0,0 +1,101 @@
> [...]
> +    ++ extraLibraries pkgs;
> +};
> +in
> +symlinkJoin {
> +  name = "bottles";
> +  paths = [
> +    (buildFHSUserEnv (fhsEnv // { name = "bottles"; runScript = "bottles"; }))
> +    (buildFHSUserEnv (fhsEnv // { name = "bottles-cli"; runScript = "bottles-cli"; }))

```suggestion
    (buildFHSUserEnvBubblewrap (fhsEnv // { name = "bottles"; runScript = "bottles"; }))
    (buildFHSUserEnvBubblewrap (fhsEnv // { name = "bottles-cli"; runScript = "bottles-cli"; }))
```
