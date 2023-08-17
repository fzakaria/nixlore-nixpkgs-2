From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Thu, 17 Aug 2023 12:12:16 +0000
Message-ID: <249297.rc1297131268@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1297128398@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1297128398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1297131268
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix b/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix
> @@ -0,0 +1,34 @@
> [...]
> +    aarch64-linux = {platform = ""; hashes = {cp39 = ""; cp310 = "";};};
> +  };
> +  selected = all."${system}";
> +in
> +{
> +  hash = selected.hashes."${pythonVersion}";
> +  platform = selected.platform;
> +}

my suggestion here is what if you left the binary hashes as just an attrset that contains everything.
(removing the aarch64-linux in the process).

Then "selected" the right hash and platform based on the attributes inside the paddlepaddle file.

I'm not sure why, but ofborg is still evaluating aarch64-linux, we have missed something.
I'm trying to think about the order of evaluation to understand where we have missed something.
