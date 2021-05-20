From: "DaveWM" <DaveWM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1config: init at 0.21.0
Date: Thu, 20 May 2021 22:06:50 +0000
Message-ID: <123716.rc636507313@nixpkgs.nixlore.dev>
In-Reply-To: <123716.rc635540682@nixpkgs.nixlore.dev>
References: <123716@nixpkgs.nixlore.dev> <123716.rc635540682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123716#discussion_r636507313
X-GitHub-Login: DaveWM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/1config/default.nix b/pkgs/tools/misc/1config/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildInputs = [ stdenv.cc.cc.lib zlib ];
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  src = fetchurl {
> +    url = "https://github.com/BrunoBonacci/1config/releases/download/0.21.0/1cfg-Linux";
> +    sha256 = "0rynj8q903i3gypgmyvv43vk0hfz3q7bk2l65pmmk6fhyg9r2r9z";
> +    executable = true;
> +  };

@legendofmiracles I've had a go at building the binaries, but I couldn't get it working unfortunately. The issue is that the build uses `leiningen` to download packages outside of nix, which AFAIK isn't allowed (or at least I couldn't get it working). In theory I could try to generate a `pom.xml` and use `mvn2nix`, but to be honest I'm still pretty new to nix and I think it would take me too long to get that working.

I think the options at this point are either: close the PR and I'll have another go when I have more time and experience, or merge it as-is. Let me know what you think would be best, or I'm happy to try another approach if I've missed something :slightly_smiling_face:.
