From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Thu, 21 Oct 2021 21:15:10 +0000
Message-ID: <141480.rc734051528@nixpkgs.nixlore.dev>
In-Reply-To: <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r734051528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp $jar $out/share/java/nzyme.jar
> +
> +    mkdir -p $out/bin
> +    cat > $out/bin/nzyme <<EOF
> +    #! $SHELL -e
> +    exec $jre/bin/java -jar $out/share/java/nzyme.jar --config-file \$1
> +    EOF
> +    chmod +x $out/bin/nzyme

Please use makeWrapper.
