From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Mon, 18 Jan 2021 10:09:43 +0000
Message-ID: <99330.rc559451481@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc559245340@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc559245340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r559451481
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      #     This can be overidden by specifying -configuration to the wrapper.
> +      #   -data:
> +      #     The application stores runtime data here. We set this to <cache-dir>/$PWD
> +      #     so that projects don't collide with each other.
> +      #     This can be overidden by specifying -configuration to the wrapper.
> +      #
> +      # Java options, such as -Xms and Xmx can be specified by setting JAVA_OPTS.
> +      makeWrapper ${jdk15}/bin/java $out/bin/jdt-language-server \

Additionally, a user can always override the JDK using an overlay, which would look something like the below. I didn't test this out so it might not be 100% correct.

```nix
self: super: 
{
  jdt-language-server = super.jdt-language-server.override {
    jdk = jdk9;
  };
}
```
