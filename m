From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sat, 05 Feb 2022 11:41:17 +0000
Message-ID: <131891.rc800049326@nixpkgs.nixlore.dev>
In-Reply-To: <131891.r873926567@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.r873926567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800049326
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-application/default.nix b/pkgs/build-support/make-darwin-application/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  writeShellScript "make-darwin-application-${name}" (''
> +    function makeDarwinApplicationPhase() {
> +    mkdir -p "$out/Applications/${name}.app/Contents/MacOS"
> +    mkdir -p "$out/Applications/${name}.app/Contents/Resources"
> +    cat > "$out/Applications/${name}.app/Contents/Info.plist" <<EOF
> +    ${builtins.concatStringsSep "\n" plistStrings}
> +    EOF
> +    cat > "$out/Applications/${name}.app/Contents/MacOS/${name}" <<EOF

I may have missed it in the comments but what's the rationale for putting a wrapper script in the application? I suppose it's to avoid copying the executable's closure into the application? I do wonder whether that's not surprising behavior. Applications are expected to be relocatable but this ties the bundle to the Nix store. Maybe this is a case of no perfect solutions being possible?
