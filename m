From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utm: 4.1.6 -> 4.2.5
Date: Fri, 05 May 2023 16:54:06 +0000
Message-ID: <230132.rc1186310651@nixpkgs.nixlore.dev>
In-Reply-To: <230132.rc1186252084@nixpkgs.nixlore.dev>
References: <230132@nixpkgs.nixlore.dev> <230132.rc1186252084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230132#discussion_r1186310651
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/utm/default.nix b/pkgs/os-specific/darwin/utm/default.nix
> @@ -33,6 +34,11 @@ stdenvNoCC.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    url = "https://github.com/utmapp/UTM.git";
> +    rev-prefix = "v";
> +  };
> +

The [GitHub REST API](https://docs.github.com/en/rest/releases/releases?apiVersion=2022-11-28) seems to have this information:

```console
❯ curl -q -L -H "Accept: application/vnd.github+json" https://api.github.com/repos/utmapp/UTM/releases | jq '.[] | select(.prerelease == false) | .tag_name'
"v4.2.5"
"v4.2.4"
"v4.1.6"
"v4.1.5"
"v4.0.9"
"v4.0.8"
"v3.2.4"
"v3.2.3"
"v3.1.5"
"v3.1.4"
```

---

For most recent:
```bash
curl -q -L -H "Accept: application/vnd.github+json" https://api.github.com/repos/utmapp/UTM/releases | jq '[.[] | select(.prerelease == false) | .tag_name ][0]' -r
```
yields: `v4.2.5`
