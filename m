From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Wed, 25 Nov 2020 19:48:28 +0000
Message-ID: <104908.rc530608575@nixpkgs.nixlore.dev>
In-Reply-To: <104908.rc530584121@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev> <104908.rc530584121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#discussion_r530608575
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Comic book reader and image viewer; python3 fork of mcomix";
> +    longDescription = "User-friendly, customizable image viewer, specifically designed to handle comic books and manga supporting a variety of container formats (including CBR, CBZ, CB7, CBT, LHA and PDF)";
> +    homepage = "https://github.com/multiSnow/mcomix3";
> +    changelog = "https://github.com/multiSnow/mcomix3/blob/gtk3/ChangeLog";
> +    license = licenses.gpl2Plus;

So in your opinion, what should I do? How about this:

```
{ #...
unrarSupport ? false
}:

# ...
  buildInputs = [ gobject-introspection p7zip lhasa mupdf ]
    ++ lib.optional (unrarSupport) unrar;
```
