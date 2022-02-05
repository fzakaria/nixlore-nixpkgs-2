From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sat, 05 Feb 2022 16:39:14 +0000
Message-ID: <131891.rc800075173@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc800049326@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc800049326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800075173
X-GitHub-Login: hexagonal-sun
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

Indeed, I think you're right.  A wrapper script seemed like the easier option.  I *think* I did try with a symbolic link to the application, but macOS didn't like that (it's very fussy regarding symlinks).
