From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flottbot: init at 0.11.0
Date: Mon, 15 May 2023 10:06:14 +0000
Message-ID: <229444.rc1193620394@nixpkgs.nixlore.dev>
In-Reply-To: <229444.patch.1f7b9b5cf3b2@nixpkgs.nixlore.dev>
References: <229444@nixpkgs.nixlore.dev> <229444.patch.1f7b9b5cf3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229444#discussion_r1193620394
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flottbot/default.nix b/pkgs/applications/networking/flottbot/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "flottbot";
> +  version = "0.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "target";
> +    repo = pname;
> +    rev = "${pname}-${version}";

Currently the url syntax is wrong, you only have to add the version in this case ande the wrapper does the rest.
You usally give the hash of a commit or the version number of a tag, you can look at other packages using the github wrapper with: ```rg fetchFromGitHub``` to get some examples
```suggestion
    rev = version;
```
