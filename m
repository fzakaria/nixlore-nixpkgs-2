From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: 1.4.1 -> 1.4.9 and add Darwin support
Date: Sat, 01 Jan 2022 14:05:27 +0000
Message-ID: <148672.rc777111764@nixpkgs.nixlore.dev>
In-Reply-To: <148672.patch.1a8e99e7f84d@nixpkgs.nixlore.dev>
References: <148672@nixpkgs.nixlore.dev> <148672.patch.1a8e99e7f84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148672#discussion_r777111764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix
> @@ -1,36 +1,61 @@
> [...]
>      repo = "tg_owt";
> -    inherit rev sha256;
> +    rev = "429a6869e4a164e0aad2d8657db341d56f9a6a6f";
> +    sha256 = "sha256-aBN2V71ffpJ8N223zqmRBVsjcJ9RrB3QnJcNhhXLZ+A=";
>      fetchSubmodules = true;
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

```suggestion
  patches = [
```
otherwise it could bitrot with the next update.
