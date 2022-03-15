From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtail: init at 4.0.0
Date: Tue, 15 Mar 2022 10:27:15 +0000
Message-ID: <164152.rc826808682@nixpkgs.nixlore.dev>
In-Reply-To: <164152.patch.298b9ae24da7@nixpkgs.nixlore.dev>
References: <164152@nixpkgs.nixlore.dev> <164152.patch.298b9ae24da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164152#discussion_r826808682
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dtail/default.nix b/pkgs/tools/system/dtail/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  doCheck = false;
> +
> +  buildInputs = lib.optionals aclSupport [ acl ];
> +
> +  tags = lib.optionals aclSupport [
> +    "linuxacl"
> +  ];

```suggestion
  tags = lib.optional aclSupport "linuxacl";
```
