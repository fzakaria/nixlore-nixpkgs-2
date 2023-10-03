From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ianny: init at 1.0.0beta.1
Date: Tue, 03 Oct 2023 18:23:16 +0000
Message-ID: <256173.rc1344541211@nixpkgs.nixlore.dev>
In-Reply-To: <256173@nixpkgs.nixlore.dev>
References: <256173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256173#discussion_r1344541211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ianny/default.nix b/pkgs/applications/misc/ianny/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ dbus.dev ];
> +
> +  # Patch to fix the /usr/ paths hardcoded within the main.rs file to point to the correct location for the program to operate fully
> +  patches = [ ./fix-paths.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace src/main.rs --replace '@out@' $out

```suggestion
    substituteInPlace src/main.rs \
      --replace '/usr/share/locale' $out/share/locale
```
with this we can avoid the patch file
