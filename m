From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wfdb: init at 10.6.2
Date: Tue, 07 Jun 2022 02:31:07 +0000
Message-ID: <176334.rc890712031@nixpkgs.nixlore.dev>
In-Reply-To: <176334.patch.ea894638b4a3@nixpkgs.nixlore.dev>
References: <176334@nixpkgs.nixlore.dev> <176334.patch.ea894638b4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176334#discussion_r890712031
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wfdb/default.nix b/pkgs/tools/misc/wfdb/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    which # Used by ./configure to find build-time dependencies
> +  ];
> +
> +  buildInputs = [
> +    # Optional dependencies

```suggestion
```

If they are truly optional, you should use conditional inclusion:

`lib.optional withExpat expat`
