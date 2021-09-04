From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint.python.pkgs.ender3v2tempfix: init at unstable-2021-04-27
Date: Sat, 04 Sep 2021 10:37:22 +0000
Message-ID: <136349.rc702268006@nixpkgs.nixlore.dev>
In-Reply-To: <136349.patch.06a91dda9cae@nixpkgs.nixlore.dev>
References: <136349@nixpkgs.nixlore.dev> <136349.patch.06a91dda9cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136349#discussion_r702268006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -206,6 +225,27 @@ in {
> [...]
> +  octolapse = buildPlugin rec {
> +    pname = "Octolapse";
> +    version = "v0.4.1";
> +
> +    src = fetchFromGitHub {
> +      owner = "FormerLurker";
> +      repo = pname;
> +      rev = version;

```suggestion
    version = "0.4.1";

    src = fetchFromGitHub {
      owner = "FormerLurker";
      repo = pname;
      rev = "v${version}";
```
