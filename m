From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Mon, 19 Jun 2023 16:12:17 +0000
Message-ID: <237824.rc1234252269@nixpkgs.nixlore.dev>
In-Reply-To: <237824.patch.a9508880249b@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.patch.a9508880249b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1234252269
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/guacamole-client/default.nix b/pkgs/servers/guacamole-client/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  passthru.tests = {
> +    inherit (nixosTests) guacamole-client;
> +  };
> +
> +  meta = {
> +    description = "Clientless remote desktop gateway";
> +    homepage = "https://guacamole.apache.org/";

You can add this to indicate that the `.war` was downloaded pre-compiled:

```nix
sourceProvenance = with lib.sourceTypes; [
  binaryBytecode
  # Maybe this one, if there are native libraries in the .war
  binaryNativeCode
];
```
