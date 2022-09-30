From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pattypan: init at 22.03
Date: Fri, 30 Sep 2022 13:13:01 +0000
Message-ID: <193698.rc984578360@nixpkgs.nixlore.dev>
In-Reply-To: <193698.patch.b401f9f9588d@nixpkgs.nixlore.dev>
References: <193698@nixpkgs.nixlore.dev> <193698.patch.b401f9f9588d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193698#discussion_r984578360
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pattypan/default.nix b/pkgs/applications/misc/pattypan/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ copyDesktopItems jdk ant makeWrapper ];
> +  buildInputs = [ (lib.getLib dconf) ];
> +
> +  buildPhase = ''
> +  export JAVA_TOOL_OPTIONS="-Dfile.encoding=UTF8"
> +  ant

Indenttion is incorrect

```suggestion
    export JAVA_TOOL_OPTIONS="-Dfile.encoding=UTF8"
    ant
```

Also you're not taking care of the `pre`/`post` hooks.
