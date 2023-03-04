From: "berryp" <berryp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian-export: init at 22.11.0
Date: Sat, 04 Mar 2023 01:37:44 +0000
Message-ID: <219334.rc1125202391@nixpkgs.nixlore.dev>
In-Reply-To: <219334.rc1125168863@nixpkgs.nixlore.dev>
References: <219334@nixpkgs.nixlore.dev> <219334.rc1125168863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219334#discussion_r1125202391
X-GitHub-Login: berryp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian-export/default.nix b/pkgs/applications/misc/obsidian-export/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "zoni";
> +    repo = "obsidian-export";
> +    rev = "v${version}";
> +    hash =
> +      if lib.stdenv.isDarwin
> +      then "sha256-mOr8QjuCkiw4rLQH3y/hlo+pPSZVvGyfb5vEGxW2/4g="
> +      else "sha256-hfYpSYDA5SsMyk1egvSzKS7/OJ176Z3NHbIT06QqSRc=";

Yeah, I found that odd, but OfBorg reported a hash mismatch for linux builds. https://logs.nix.ci/?attempt_id=e39149eb-b98e-4a9b-bc25-1590498d9d29&key=nixos%2Fnixpkgs.219334.

After at the logs again today I noticed that for Darwin the file mode for one docs/CONTRIBUTING.md is changed https://logs.nix.ci/?attempt_id=bd42b712-86b9-4508-8693-164a579ec453&key=nixos%2Fnixpkgs.219334

```
 * tag               v22.11.0   -> FETCH_HEAD
T       docs/CONTRIBUTING.md
```

I'd like to avoid the dual hash case so I'll dig around and see if I can address this.
