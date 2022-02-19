From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Sat, 19 Feb 2022 00:30:50 +0000
Message-ID: <160192.rc810414816@nixpkgs.nixlore.dev>
In-Reply-To: <160192.rc807445093@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.rc807445093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r810414816
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oil/default.nix b/pkgs/applications/misc/oil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  postUnpack = ''
> +    sed -i 's/$LIBDIR/$LOCALLIB/g' oil-${version}/src/oil
> +  '';
> +
> +  buildInputs = [ jq peco ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  dontPatchShebangs = true;

Oh, now that im looking at this more closely, it seems like we don't need what my comment above does. The error is from a completely unrelated file, which we need to patch instead:
```bash
substituteInPlace src/json-to-line.jq --replace \
  "/usr/bin/env -S jq" "${jq}/bin/jq"
```
The program tries to execute `jq` directly, which the automatic shebang patching mechanism doesn't understand. It does this for `awk` as well in `src/oil/format-columns.awk`, which you would need to patch the same way. See the [source](https://github.com/AndreiUlmeyda/oil/blob/a4db70e8afe9e3e7218f603f04c77ac3b30fc7a6/src/format-columns.awk#L1).

 With both of those files patched, we shouldn't need `dontPatchShebangs` anymore .This way we can also remove the wrapping of `PATH` to make the dependencies available in the install phase, which is nice :)
