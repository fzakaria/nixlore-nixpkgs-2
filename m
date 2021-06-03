From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 03 Jun 2021 07:30:19 +0000
Message-ID: <125350.rc644554102@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r644554102
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    longDescription = ''
> +        TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge.
> +        TypeDB provides the knowledge engineering tools for developers to easily leverage the power of Knowledge Representation and Automated
> +        Reasoning when building complex systems. Ultimately, TypeDB serves as the knowledge-base foundation for intelligent systems.
> +    '';
> +    homepage = "https://www.grakn.ai/";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.all;

```suggestion
    platforms = lib.attrNames typedbDirs;
```

Or perhaps it's nicer to have a single attrset of systems containing in each attribute an attrset with the dir and the src. That way you don't duplicate the list of systems and you don't have to choose arbitrarily here.
