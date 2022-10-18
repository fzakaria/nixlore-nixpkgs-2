From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Tue, 18 Oct 2022 12:15:04 +0000
Message-ID: <190181.rc998126878@nixpkgs.nixlore.dev>
In-Reply-To: <190181.patch.9b7dc6cb1c6b@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.patch.9b7dc6cb1c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r998126878
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/garage.nix b/nixos/tests/garage.nix
> @@ -0,0 +1,168 @@
> [...]
> +      virtualisation.diskSize = 2 * 1024;
> +    };
> +
> +
> +in {
> +  name = "garage";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ raitobezarius ];

Could the `with` be scoped only to maintainers, as it isn't used otherwise.
```diff
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ raitobezarius ];
+  meta = {
+    maintainers = with pkgs.lib.maintainers;  [ raitobezarius ];
```
