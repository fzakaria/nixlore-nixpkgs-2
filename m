From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Sun, 23 Apr 2023 19:34:14 +0000
Message-ID: <227765.rc1174632406@nixpkgs.nixlore.dev>
In-Reply-To: <227765.rc1174596921@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev> <227765.rc1174596921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#discussion_r1174632406
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/darling/default.nix b/pkgs/applications/emulators/darling/default.nix
> @@ -0,0 +1,172 @@
> [...]
> +    sed -i 's|SETUID||g' src/startup/CMakeLists.txt
> +    sed -i 's|SETGID||g' src/external/basic_cmds/CMakeLists.txt
> +  '';
> +
> +  nativeBuildInputs = [
> +    ccWrapperBypass
> +
> +    python2

I submitted [a patch](https://github.com/darlinghq/darling/pull/1356) upstream to make bytecode compilation optional. Disabling it does hurt performance, but it's not really used much so it's okay.
