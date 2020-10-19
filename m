From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Mon, 19 Oct 2020 22:37:48 +0000
Message-ID: <100660.rc508102720@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc508095458@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc508095458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r508102720
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/java
> +
> +    install -Dm644 target/${pname}-${version}.jar $out/share/java
> +    # create a wrapper that will automatically set the classpath
> +    # this should be the paths from the dependency derivation
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +          --add-flags "-classpath $out/share/java/${pname}-${version}.jar:${classpath}" \

I agree with you if this was a real nixpkgs derivation for a real package but this is intended to be a working snippet to read through. Keeping it not fully declarative and overrideable might be the best approach.

Not sure I see your point about the _repository_;  doing 
`classpath=$(find ${repository} -name "*.jar" -printf ':%h/%f');` will require the derivation to be in the /nix/store or will build it during interpolation.
