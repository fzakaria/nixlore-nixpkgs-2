From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Fri, 24 Mar 2023 11:24:05 +0000
Message-ID: <221862.rc1147449071@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1147437257@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1147437257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1147449071
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +    # Create a wrapper script for the executable
> +    mkdir -p $out/bin
> +    cat > $out/bin/${pname} <<EOF
> +    #!${runtimeShell}
> +    nohup $opt/pulsar --no-sandbox "\$@" > /dev/null 2>&1 &
> +    EOF
> +    chmod +x $out/bin/${pname}

Looking at `makeWrapper`, I couldn't see how it could handle the `nohup`, nor the redirection to /dev/null

(The truly best course of action would be to patch then link `${src}/opt/Pulsar/resources/pulsar.sh` which handle all that, but the script makes wild assumptions about respecting the FHS, while essentially boiling down to doing the same thing as this wrapper)
